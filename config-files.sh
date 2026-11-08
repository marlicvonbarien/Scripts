#!/bin/bash

# Remove prepopulated conf files
rm ~/.config/hypr/hyprland.lua
rm ~/.config/hypr/hyprpaper.conf
rm ~/.config/hypr/scripts
rm ~/.config/hypr/hypridle.conf
rm ~/.config/hypr/hyprlock.conf
rm ~/.bashrc

# Set hard links
ln ~/ConfFiles/hyprland.lua ~/.config/hypr/hyprland.lua
ln ~/ConfFiles/hyprpaper.conf ~/.config/hypr/hyprpaper.conf
ln ~/confFiles/scripts ~/.config/hypr/scripts
ln ~/ConfFiles/hypridle.conf ~/.config/hypr/hypridle.conf
ln ~/ConfFiles/hyprlock.conf ~/.config/hypr/hyprlock.conf 
ln -s ~/ConFiles/.bashrc ~/.bashrc
