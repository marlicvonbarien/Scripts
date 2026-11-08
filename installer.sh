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
sudo pacaman -S nvim libreoffice btop mpv yazi alsa-utils pipewire-pulse nvidia-utils nvidia-open nvidia-settings bluetui comicread python rust go base-devel make zip unzip cargo elephant-bin nfs-utils syncthing

# Update sysemtctl
systemctl --use enable --now pipewire wireplumber pipewire-pulse

# Install compiled programs
mkdir Compiled

# Install Gophertube
git clone https://github.com/krishnassh/gophertube
cd gophertube
./install.sh
cd ..

# Install ani-cli
git clone https://aur.archlinux.org/ani-cli.git
cd ani-cli
makepkg -sirc
cd ..

# Install walker launcher
git clone https://github.com/abenz1267/walker.git
cd walker
cargo build --release
cd ..

####################################################
# Make needed Directories
####################################################
sudo mkdir -p /usr/share/backgrounds
sudo touch /etc/plasmalogin.conf

#####################################################
# Start System services
#####################################################
systemctl --user enable --now syncthing
systemctl --user enable --now hypridle.service
systemctl --user start hypridle.service
####################################################
# Link Config Files
####################################################
config-files.sh
