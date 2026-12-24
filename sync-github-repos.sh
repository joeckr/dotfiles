#!/bin/sh

main() {
    for command in gh git; do
        if ! command -v "$command" >/dev/null 2>&1; then
            echo "Error: $command is required." >&2
            exit 1
        fi
    done

    export GIT_TERMINAL_PROMPT=0
    export GH_PROMPT_DISABLED=1

    work_dir="$HOME/Work"
    if ! mkdir -p "$work_dir"; then
        echo "Error: could not create $work_dir." >&2
        exit 1
    fi

    repo_list=$(mktemp) || exit 1
    trap 'rm -f "$repo_list"' EXIT
    trap 'rm -f "$repo_list"; exit 129' HUP
    trap 'rm -f "$repo_list"; exit 130' INT
    trap 'rm -f "$repo_list"; exit 143' TERM

    if ! gh api --hostname github.com --paginate \
        'user/repos?affiliation=owner&per_page=100' \
        --jq '.[] | select(.archived | not) | "\(.full_name)\t\(.default_branch // "")"' \
        > "$repo_list" </dev/null; then
        echo "Error: could not list owned GitHub repositories. Check gh authentication." >&2
        exit 1
    fi

    failed=0
    tab=$(printf '\t')
    while IFS="$tab" read -r repo default_branch <&3; do
        [ -n "$repo" ] || continue

        name=${repo#*/}
        path="$work_dir/$name"

        if [ ! -e "$path" ] && [ ! -L "$path" ]; then
            echo "Cloning $repo..."
            if ! gh repo clone --no-upstream "github.com/$repo" "$path" </dev/null; then
                echo "Error: could not clone $repo." >&2
                failed=1
            fi
            continue
        fi

        if [ ! -d "$path" ] || [ ! -e "$path/.git" ]; then
            echo "Error: $path exists but is not a Git working tree; skipping." >&2
            failed=1
            continue
        fi

        origin=$(git -C "$path" remote get-url origin 2>/dev/null) || {
            echo "Error: $path has no origin remote; skipping." >&2
            failed=1
            continue
        }
        origin=$(printf '%s' "$origin" | tr '[:upper:]' '[:lower:]')
        expected=$(printf '%s' "$repo" | tr '[:upper:]' '[:lower:]')
        case "$origin" in
            "https://github.com/$expected" | "https://github.com/$expected.git" | \
            "git@github.com:$expected" | "git@github.com:$expected.git" | \
            "ssh://git@github.com/$expected" | "ssh://git@github.com/$expected.git") ;;
            *)
                echo "Error: $path has a different origin ($origin); skipping." >&2
                failed=1
                continue
                ;;
        esac

        if ! status=$(git -C "$path" status --porcelain); then
            echo "Error: could not inspect $path; skipping." >&2
            failed=1
            continue
        fi
        if [ -n "$status" ]; then
            echo "Warning: $path has uncommitted changes; skipping." >&2
            continue
        fi

        echo "Updating $repo..."
        if ! git -C "$path" fetch --prune origin </dev/null; then
            echo "Error: could not fetch $repo." >&2
            failed=1
            continue
        fi

        if [ -z "$default_branch" ] || \
           ! git -C "$path" show-ref --verify --quiet "refs/remotes/origin/$default_branch"; then
            echo "Warning: $repo has no remote branch '${default_branch:-default}'; skipping." >&2
            continue
        fi

        current_branch=$(git -C "$path" branch --show-current 2>/dev/null)
        if [ "$current_branch" = "$default_branch" ]; then
            if ! git -C "$path" merge --ff-only "refs/remotes/origin/$default_branch"; then
                echo "Error: could not fast-forward $repo on $default_branch." >&2
                failed=1
            fi
        else
            if git -C "$path" show-ref --verify --quiet "refs/heads/$default_branch"; then
                if ! git -C "$path" fetch -q . "refs/remotes/origin/$default_branch:refs/heads/$default_branch"; then
                    echo "Error: could not fast-forward $repo ($default_branch) in place." >&2
                    failed=1
                    continue
                fi
            else
                if ! git -C "$path" branch --track "$default_branch" "refs/remotes/origin/$default_branch" >/dev/null; then
                    echo "Error: could not create local $default_branch for $repo." >&2
                    failed=1
                    continue
                fi
            fi

            if [ -n "$current_branch" ]; then
                echo "Note: $repo is on branch '$current_branch' (updated '$default_branch' in place)."
            else
                echo "Note: $repo is in detached HEAD state (updated '$default_branch' in place)."
            fi
        fi
    done 3< "$repo_list"

    exit "$failed"
}

main "$@"
