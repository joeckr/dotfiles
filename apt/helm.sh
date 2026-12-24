#!/bin/sh
curl -fsSL https://baltocdn.com/helm/signing.asc | sudo gpg --dearmor --yes -o /usr/share/keyrings/helm.gpg
echo "deb [signed-by=/usr/share/keyrings/helm.gpg] https://baltocdn.com/helm/stable/debian/ all main" | sudo tee /etc/apt/sources.list.d/helm-stable-debian.list >/dev/null
sudo apt-get update
sudo apt-get install -y helm
