#!/bin/bash

echo "Reverting system to default..."

sudo ufw disable
sudo ufw --force reset

sudo systemctl disable apparmor

sudo rm -f /etc/sysctl.d/99-secure.conf
sudo sysctl --system

echo "Reset complete. Reboot recommended."
