#!/bin/sh
echo "This script will install a number of things on you Fedora based laptop."
echo "Some software may require prompts, but most should be skipped."
echo "**WARNING** system will reboot once complete **WARNING**"

sudo dnf update -y
sudo dnf upgrade -y

cd dnf || exit

sh alacritty.sh
sh ansible.sh
sh antigravity.sh
sh aws-cli.sh
sh brave.sh
sh chrome.sh
sh chromium.sh
sh docker.sh
sh edge.sh
sh firefox.sh
sh gh-cli.sh
sh gimp.sh
sh gitleaks.sh
sh go.sh
sh gparted.sh
sh hadolint.sh
sh helix.sh
sh helm.sh
sh inkscape.sh
sh kate.sh
sh kind.sh
sh kubectl.sh
sh kubectx.sh
sh lua.sh
sh lutris.sh
sh mise.sh
sh navi.sh
sh nodejs.sh
sh obs-studio.sh
sh ollama.sh
sh openjdk.sh
sh openssh.sh
sh openssl.sh
sh opentofu.sh
sh openvpn.sh
sh podman.sh
sh pytest.sh
sh python.sh
sh retroarch.sh
sh rust.sh
sh shellcheck.sh
sh steam.sh
sh trivy.sh
sh uv.sh
sh vim.sh
sh vlc.sh
sh vscode.sh
sh waydroid.sh
sh yamllint.sh

cd ../flatpak || exit
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

sh discord.sh
sh godot.sh
sh headlamp.sh
sh heroic.sh
sh kdenlive.sh
sh obsidian.sh
sh podman-desktop.sh
sh protonup-qt.sh
sh rust-desk.sh
sh slack.sh

cd ../curl || exit

sh actionlint.sh
sh betterleaks.sh
sh hk.sh
sh oc.sh
sh opencode.sh
sh pkl.sh
sh talosctl.sh
sh tombi.sh
sh zed.sh
sh zizmor.sh

cd ../npm || exit

sh angular-cli.sh
sh nodemon.sh
sh vue-cli.sh
