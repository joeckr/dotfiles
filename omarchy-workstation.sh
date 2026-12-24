#!/bin/sh
echo "This script will install a number of things on your Omarchy (Arch) workstation."
echo "Some software may require prompts, but most should be skipped."
echo "**WARNING** system will reboot once complete **WARNING**"

sudo pacman -Syu --noconfirm

# Pacman installation scripts
cd pacman || exit
sh ansible.sh       # IT automation and configuration management
sh aws-cli.sh       # AWS CLI
sh chromium.sh      # Browser of choice for debugging/testing
sh discord.sh       # Talking to friends
sh docker.sh        # Container things. I use primarily for local development
sh firefox.sh       # In case it is not already installed. Browser of choice for coding things
sh gimp.sh          # Image editing
sh github-cli.sh    # Add GitHub CLI so that I can login :)
sh gitleaks.sh      # Finds secrets in codebase
sh go.sh            # Go programming language
sh gparted.sh       # Storage/Disk management
sh helix.sh         # Post-modern modal text editor
sh helm.sh          # Kubernetes package manager
sh kind.sh          # Kubernetes in Docker
sh kubectl.sh       # CLI tool for controlling Kubernetes environments
sh kubectx.sh       # Fast kubectl context and namespace switcher
sh lua.sh           # Lua programming language
sh mise.sh          # Tool to streamline installing application dependencies
sh neovim.sh        # Terminal based text editor
sh nodejs.sh        # Node programming language
sh obs-studio.sh    # Screen capture (Both local and through capture card)
sh obsidian.sh      # Notes
sh ollama.sh        # Local AI. Great for parsing through recently output things in the terminal
sh openjdk.sh       # Open Source Java programming language dev kit
sh openssh.sh       # SSH stuff
sh openssl.sh       # Important for web development and such
sh opentofu.sh      # Open-source Terraform alternative
sh openvpn.sh       # VPN into your own networks! Or others
sh podman.sh        # Container things. I use primarily to test helm charts and run in my homelab
sh pytest.sh        # Python testing framework
sh python.sh        # Python programming language
sh retroarch.sh     # RetroArch emulator
sh rpi-imager.sh    # Raspberry Pi Imaging Utility
sh rust.sh          # Rust programming language
sh shellcheck.sh    # Shell script static analysis
sh talosctl.sh      # Talos Container Platform
sh tombi.sh         # TOML linter and formatter
sh trivy.sh         # Security vulnerability scanner
sh uv.sh            # Fast python package installer
sh vim.sh           # Terminal based text editor
sh vlc.sh           # All hail traffic cone media player
sh waydroid.sh      # Android on Linux
sh yamllint.sh      # YAML linter
sh yay.sh           # Package Manager for AUR
sh zed.sh           # One of a few text editors
sh zizmor.sh        # GitHub Actions security auditor

# AUR packages via yay
cd ../yay || exit
sh antigravity.sh   # Google Antigravity IDE and CLI
sh betterleaks.sh   # Secrets scanner
sh brave.sh         # Browser of choice for gaming things
sh chrome.sh        # Browser of choice for work things
sh edge.sh          # Microsoft Edge browser
sh hadolint.sh      # Dockerfile linter
sh headlamp.sh      # Kubernetes web UI
sh hk.sh            # Pre-commit hooks manager
sh oc.sh            # OpenShift CLI
sh opencode.sh      # AI coding agent for the terminal
sh pkl.sh           # Apple's Pkl configuration language
sh rust-desk.sh     # Remote desktop software
sh slack.sh         # Team messaging
sh vscode.sh        # Visual Studio Code IDE

# Standalone tools via curl/mise
cd ../curl || exit
sh arbitre.sh       # GitHub Actions workflow linter

# NPM packages
cd ../npm || exit
sh angular-cli.sh   # CLI tools for Angular framework
sh nodemon.sh       # Recompiles Node code as you make changes
sh vue-cli.sh       # CLI tools for Vue framework

# Omarchy configs
cd ../omarchy || exit
sh hypr.sh          # Hyprland configuration overrides

reboot
