# Dotfiles

This repository serves as a source of truth for installing software across my machines and making distro hopping as seamless as possible.

As a software engineer, gamer, and occasional content creator, these scripts allow me to quickly bootstrap my development environment, gaming setup, and media creation tools.

> [!NOTE]
> **Windows is explicitly not supported.** I encountered too many issues and do not wish to support it.

---

## Supported Environments & Bootstrap Profiles

The repository provides automated bootstrap entrypoints tailored for specific operating systems and machine profiles:

| Script | Platform | Profile | Description |
|---|---|---|---|
| `macbook.sh` | macOS | Workstation | Installs Homebrew, command-line utilities, GUI apps (casks), and global NPM packages. |
| `cachy-workstation.sh` | Arch Linux / CachyOS | Workstation | Updates the system and installs development tools, terminal utilities, desktop apps via Pacman, AUR packages via Yay, and global NPM packages. |
| `cachy-gaming.sh` | Arch Linux / CachyOS | Gaming & Media | Installs gaming platforms (Steam, Lutris, Heroic), emulators (Dolphin, RetroArch), streaming tools (Sunshine, OBS Studio), controller utilities (xone), and dev tools. |
| `omarchy-workstation.sh` | Arch Linux / Omarchy | Workstation | Updates the system and installs development tools, Kubernetes/cloud utilities, desktop apps via Pacman, AUR packages via Yay, and global NPM packages tailored for Omarchy. |
| `fedora-workstation.sh` | Fedora Linux | Workstation | Updates the system and installs RPM packages via DNF, desktop applications from Flathub via Flatpak, standalone tools via curl, and global NPM packages. |
| `debian-jumpbox.sh` | Debian (Raspberry Pi 5, arm64) | Jump Box | Headless SSH/tmux box for testing and reviewing homelab PRs: installs apt packages, `gh`, Node.js, kubectl/helm/Talos/oc tooling, Podman (with `docker` CLI compatibility), and Gemini CLI (sign in with Google to use an AI Pro subscription). |

> [!WARNING]
> `cachy-workstation.sh`, `cachy-gaming.sh`, and `omarchy-workstation.sh` will automatically reboot the machine upon successful completion.

---

## Repository Architecture

To avoid monolithic, inflexible setups, software installations are split into individual, modular scripts categorized by package manager:

```text
.
├── apt/                   # Debian native packages and repository setups
├── brew/                  # macOS Homebrew formulas and casks
├── containers/            # Container engine configs (rootless / hardened image testing)
├── curl/                  # Standalone binary installer scripts (hk, zed)
├── dnf/                   # Fedora native RPM packages and repository setups
├── flatpak/               # Flathub sandboxed desktop applications
├── npm/                   # Global Node.js utilities and CLIs
├── omarchy/               # Omarchy-specific desktop configs (Hyprland)
├── pacman/                # Arch Linux official repository packages
├── yay/                   # Arch User Repository (AUR) helper scripts
├── cachy-gaming.sh        # Arch / CachyOS gaming bootstrap entrypoint
├── cachy-workstation.sh   # Arch / CachyOS workstation bootstrap entrypoint
├── debian-jumpbox.sh      # Debian Raspberry Pi 5 jump box bootstrap entrypoint
├── fedora-workstation.sh  # Fedora workstation bootstrap entrypoint
├── macbook.sh             # macOS bootstrap entrypoint
├── omarchy-workstation.sh # Arch / Omarchy workstation bootstrap entrypoint
├── sync-github-repos.sh   # Clone and update owned GitHub repositories
├── mise.toml              # Tool version configuration and task runner
└── hk.pkl                 # Pre-commit hooks and repo lint configuration
```

### Running Standalone Installers

Any tool can be installed or re-installed independently without running an entire bootstrap script:

```sh
# Install Zed editor on macOS
sh brew/zed.sh

# Install Neovim on Arch/CachyOS
sh pacman/neovim.sh

# Install Obsidian via Flatpak on Fedora
sh flatpak/obsidian.sh
```

### Syncing GitHub Repositories

Install Git and the GitHub CLI, and authenticate with `gh auth login`, then run:

```sh
sh sync-github-repos.sh
```

The script creates `~/Work` if needed and clones all non-archived repositories
owned by the authenticated GitHub account, including private repositories
accessible to it. On subsequent runs, it fetches and prunes `origin` and
fast-forwards each repository's default branch. If a repository is checked out
to another branch (such as a PR branch under review) or a detached `HEAD`, it
fast-forwards the default branch in place without switching away. Dirty
directories and empty repositories are skipped with a warning; mismatched
remotes or branches requiring a merge are reported as errors. Archived and
organization-owned repositories are not included.

---

## Container Configuration & Hardened Testing Environment

To ensure containerized applications and Helm charts tested locally run cleanly when deployed to hardened Kubernetes environments, Podman is preconfigured to enforce rootless, hardened container runtime constraints (aligned with Kubernetes **`restricted` Pod Security Standards**).

The centralized configuration is maintained in [`containers/containers.conf`](containers/containers.conf) and automatically deployed to `~/.config/containers/containers.conf` by the platform installation scripts:

| Security Rule | Podman Configuration | Description |
|---|---|---|
| **Random UID (`MustRunAsRange`)** | `userns = "auto"` | Isolates containers within dynamic subordinate UID/GID ranges from `/etc/subuid` and `/etc/subgid`. Containers run unprivileged on the host without mapping host root. |
| **Drop Capabilities** | `default_capabilities = ["NET_BIND_SERVICE"]` | Drops all standard root capabilities (`CHOWN`, `DAC_OVERRIDE`, `FOWNER`, `SETUID`, `SETGID`, `SYS_CHROOT`, etc.) and permits only `NET_BIND_SERVICE`. |
| **Disallow Privileged** | `privileged = false` | Disallows privileged container execution by default. |
| **Seccomp Profile** | `seccomp_profile = "/usr/share/containers/seccomp.json"` | Enforces the runtime default seccomp system call filter (`RuntimeDefault`). |
| **Namespace Isolation** | `cgroupns`, `ipcns`, `pidns`, `utsns = "private"` | Enforces private container namespaces (host namespaces are forbidden in restricted profiles). |

### macOS Podman Machine Integration

On macOS, [`brew/podman.sh`](brew/podman.sh) automates the machine lifecycle:

1. Deploys `containers/containers.conf` to `~/.config/containers/containers.conf` on the host.
2. Initializing `podman machine init` automatically mounts `~/.config/containers` into `/etc/containers` inside the Fedora CoreOS VM.
3. Automatically symlinks `/etc/containers/containers.conf` to the VM user's config (`~core/.config/containers/containers.conf`) and restarts the Podman API service so all container runs immediately enforce these constraints.

### Verifying Compliance Locally

You can verify that hardened runtime constraints are active using standard Podman commands:

```sh
# 1. Verify capability bitmask (0x400 corresponds strictly to CAP_NET_BIND_SERVICE)
podman run --rm alpine grep CapEff /proc/self/status

# 2. Verify that unauthorized operations like chown are rejected
podman run --rm alpine sh -c "touch /tmp/test && chown 1000 /tmp/test"
# Output: chown: /tmp/test: Operation not permitted

# 3. Verify user namespace subordinate UID mapping
podman run --rm alpine cat /proc/self/uid_map
# Output: 0 1 1024
```

---

## Development & Local Tooling

This repository uses [mise](https://mise.jdx.dev/) for managing tool runtimes and [hk](https://github.com/jdx/hk) for pre-commit hooks and local quality checks.

### Managed Tools

Tool versions are pinned in [`mise.toml`](file:///Users/josephking/Code/projects/dotfiles/mise.toml):

- **arbitre**: GitHub Actions workflow linter
- **betterleaks**: Secrets detection
- **hk**: Fast Git hooks manager and runner
- **pkl**: Apple's Pkl configuration language evaluator
- **shellcheck**: Shell script static analysis
- **tombi**: TOML linter and formatter
- **zizmor**: Security audit for GitHub Actions

### Setup & Common Tasks

1. **Install hooks, repo settings, and dependencies**:
   ```sh
   mise run install
   ```
   *Runs `repo-settings` (configures GitHub repo settings via `gh`) and `hk install --mise` to register pre-commit and commit-msg hooks.*

2. **Run repository checks**:
   ```sh
   mise run hk
   ```
   *Executes all linters, formatters, leak scans, and hook validations across all files in the repository.*

---

## Continuous Integration & Security

Automated workflows in `.github/workflows/` validate every change using reusable workflows from [`joeckr/ci-templates`](https://github.com/joeckr/ci-templates):

- **Lint Scan** (`lint.yml`): Runs `arbitre`, `commitlint` (enforcing [Conventional Commits](https://www.conventionalcommits.org/)), and `shellcheck`.
- **Security Audit** (`security.yml`): Runs `betterleaks` for secret detection and `zizmor` for GitHub Actions workflow auditing.
- **Automated Releases** (`release.yml`): Publishes semantic releases and updates changelogs upon merging to `main`.

## Support

If you find this project useful, consider supporting my work on [Ko-fi](https://ko-fi.com/joeckr):

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/joeckr)

## License

Please refer to the `LICENSE` file for details.
