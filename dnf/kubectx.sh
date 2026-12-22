#!/bin/sh
sudo dnf install -y dnf-plugins-core
sudo dnf copr enable -y audron/kubectx
sudo dnf install -y kubectx
