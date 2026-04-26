#!/bin/bash

echo "Setting up full security environment..."

sudo pacman -Syu --noconfirm

sudo pacman -S --noconfirm \
base-devel git vim sudo \
ufw lynis apparmor audit fail2ban iptables-nft

sudo systemctl enable ufw
sudo systemctl enable NetworkManager
sudo systemctl enable apparmor
sudo systemctl enable auditd
sudo systemctl enable fail2ban

echo "Setup complete. Run build.sh next."
