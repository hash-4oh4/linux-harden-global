#!/bin/bash

echo "[*] Applying CIS configurations..."

# Password policy
sudo sed -i 's/^PASS_MAX_DAYS.*/PASS_MAX_DAYS 90/' /etc/login.defs
sudo sed -i 's/^PASS_MIN_DAYS.*/PASS_MIN_DAYS 7/' /etc/login.defs
sudo sed -i 's/^PASS_WARN_AGE.*/PASS_WARN_AGE 7/' /etc/login.defs

# Sysctl hardening
sudo tee /etc/sysctl.d/99-secure.conf > /dev/null <<EOF
kernel.randomize_va_space=2
kernel.kptr_restrict=2
kernel.dmesg_restrict=1
net.ipv4.ip_forward=0
net.ipv4.conf.all.accept_redirects=0
net.ipv4.conf.all.accept_source_route=0
EOF

sudo sysctl --system

echo "[*] CIS configurations applied."
