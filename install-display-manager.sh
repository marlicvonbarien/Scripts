#!/bin/bash
sudo pacman -S plasma-login-manager
sudo systemctl disable ssdm
sudo systemctl enable plasmalogin.service
sudo ln -s ~/ConfFiles/plasmalogin.conf /etc/plasmalogin.conf
