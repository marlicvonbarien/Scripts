#!/bin/bash

####################################################
# Install packages
#
# Author: MarlicVonBarien
# Created: 20261108
# Updated: 20261108
####################################################
./install-display-manager.sh

# Install hyprland dependencies:
sudo pacman -S --noconfirm --needed hyprpaper hyprland hyprpicker hypridle hyprlock hyprcursor dolphin rofi ghostty vivaldi waybar keepassxc cliphist wl-paste hypridle hyprpolkitagent dunst nwg-bar noto-fonts ttf-nerd-fonts-symbols pulsemixer pavucontrol wireplumber dosfstools ghostscript poppler cups avahi nss-mdns system-config-printer obsidian

sudo systemctl enable --now avahi-daemon.service
sudo systemctl enable --now cups.service

# TODO: Find a way to check status of installs
echo "Initial Desktop set up complete"


# Install secondary programs
sudo pacman -S --noconfirm --needed nvim libreoffice btop mpv yazi alsa-utils pipewire-pulse nvidia-utils nvidia-open nvidia-settings bluetui comicread python rust go base-devel make zip unzip cargo elephant-bin nfs-utils syncthing manga-tui feh pv clang

# Update sysemtctl
systemctl --use enable --now pipewire wireplumber pipewire-pulse
systemctl --use enable --now cups avahi nss-mdns system-config-printer

sudo mkdir -p /mnt/nfs
sudo mount -t nfs4 10.0.0.197:/mnt/nfsshare /mnt/nfs

sudo echo > "10.0.0.197:/mnt/nfs nfs4 defaults,_netdev,x-systemd.automount 0 0 " > /etc/fstab
sudo systemctl daemon-reload
# Install compiled programs
mkdir Compiled
cd Compiled

# Install Gophertube
if [[ ! -d "gophertube" ]]; then 
	git clone https://github.com/krishnassh/gophertube
fi
cd gophertube
chmod +x install.sh
./install.sh
cd ..

# Install ani-cli
if [[ ! -d "ani-cli" ]]; then
	git clone https://aur.archlinux.org/ani-cli.git
fi
cd ani-cli
makepkg -sirc --noconfirm
cd ..

# Install walker launcher
if [[ ! -d "walker" ]]; then
	git clone https://github.com/abenz1267/walker.git
fi
cd walker
cargo build --release
sudo cp target/release/walker /usr/local/bin
cd ..

####################################################
# Install TaskWarrior
####################################################
git clone https://github.com/GothenburgBitFactory/taskwarrior.git
cd taskwarrior
git checkout stable
cmake -S -B build -DCMAKE_BUILD_TYPE=Release --noconfirm
cmake --build build --noconfirm
sudo cmake --install build --noconfirm
cd ..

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
./config-files.sh
