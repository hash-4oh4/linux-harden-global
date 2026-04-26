#!/bin/bash

echo "[*] Enabling firewall..."
sudo ufw --force reset
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw enable

echo "[*] Enabling AppArmor and Fail2Ban..."
sudo systemctl start apparmor
sudo systemctl start auditd
sudo systemctl enable fail2ban

echo "[*] Enabling audit logging..."
sudo systemctl start auditd

echo "[*] Blacklisting USB Storage..."
sudo tee /etc/modprobe.d/blacklist.conf
