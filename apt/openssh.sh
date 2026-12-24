#!/bin/sh
sudo apt-get install -y openssh-server openssh-client
sudo systemctl enable --now ssh
