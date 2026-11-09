#!/bin/bash

# Remove prepopulated conf files
rm -f ~/.config/hypr/hyprland.lua
rm -f ~/.config/hypr/hyprpaper.conf
rm -rf ~/.config/hypr/scripts
rm -f ~/.config/hypr/hypridle.conf
rm -f ~/.config/hypr/hyprlock.conf
rm -f ~/.bashrc

rm -rf ~/.config/nvim
rm -rf ~/.config/waybar
rm -rf ~/.config/walker

# Set hard links
mkdir -p ~/.config/hypr
ln -sf ~/ConfFiles/hyprland.lua ~/.config/hypr/hyprland.lua
ln -sf~/ConfFiles/hyprpaper.conf ~/.config/hypr/hyprpaper.conf
ln -s ~/ConfFiles/scripts ~/.config/hypr/scripts
ln -sf ~/ConfFiles/hypridle.conf ~/.config/hypr/hypridle.conf
ln -sf ~/ConfFiles/hyprlock.conf ~/.config/hypr/hyprlock.conf 
ln -s ~/ConfFiles/.bashrc ~/.bashrc

mkdir -p ~/.config/nvim
ln -sf ~/ConfFiles/nvim/init.lua ~/.config/nvim/init.lua
ln -sf ~/ConfFiles/nvim/lazy-lock.json ~/.config/nvim/lazy-lock.json

ln -sf ~/ConfFiles/waybar ~/.config/waybar
ln -sf ~/ConfFiles/walker ~/.config/walker
