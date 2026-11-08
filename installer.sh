#!bin/bash

####################################################
# Install packages
#
# Author: MarlicVonBarien
# Created: 20261108
# Updated: 20261108
####################################################
install-display-manager.sh

# Install hyprland dependencies:
sudo pacman -S hyprpaper hyprland hyprpicker hypridle hyprlock hyprcursor dolphin rofi ghostty walker vivaldi waybar keepassxc cliphist wl-paste hypridle hyprpolkitagent dunst nwg-bar noto-fonts ttf-nerd-fonts-symbols pulsemixer pavucontrol wireplumber

# TODO: Find a way to check status of installs
echo "Initial Desktop set up complete"


# Install secondary programs
sudo pacaman -S nvim libreoffice btop mpv yazi alsa-utils pipewire-pulse nvidia-utils nvidia-open nvidia-settings

# Update sysemtctl
systemctl --use enable --now pipewire wireplumber pipewire-pulse

####################################################
# Link Config Files
####################################################
config-files.sh
