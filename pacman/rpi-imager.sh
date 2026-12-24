#!/bin/sh
# xorg-xhost is required so rpi-imager can authorize root via XWayland (xhost +SI:localuser:root) when elevated with pkexec
sudo pacman -S --noconfirm --needed rpi-imager xorg-xhost
