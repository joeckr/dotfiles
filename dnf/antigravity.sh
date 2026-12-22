#!/bin/sh
cat <<'EOF' | sudo tee /etc/yum.repos.d/antigravity.repo > /dev/null
[antigravity-rpm]
name=Antigravity RPM Repository
baseurl=https://us-central1-yum.pkg.dev/projects/antigravity-auto-updater-dev/antigravity-rpm
enabled=1
gpgcheck=0
EOF

sudo dnf makecache
sudo dnf install -y antigravity

curl -fsSL https://antigravity.google/cli/install.sh | bash
