#!/bin/sh
echo "This script will set up a Debian Raspberry Pi 5 (arm64) jump box."
echo "Purpose: remote in (SSH/mosh/tmux) and test/review homelab PRs with Gemini CLI."

sudo apt-get update
sudo apt-get upgrade -y

cd apt || exit

sh base.sh
sh openssh.sh
sh gh-cli.sh
sh nodejs.sh
sh mise.sh
sh python.sh
sh shellcheck.sh
sh podman.sh
sh kubectl.sh
sh helm.sh

cd ../curl || exit

sh arbitre.sh
sh agy.sh
sh hk.sh
sh oc.sh
sh opencode.sh
sh pkl.sh
sh talosctl.sh
sh tombi.sh
sh zizmor.sh

cd ../npm || exit

sh gemini-cli.sh

echo "Done. Next steps: 'gh auth login', run 'sh sync-github-repos.sh', then run 'gemini' and choose 'Sign in with Google'."
