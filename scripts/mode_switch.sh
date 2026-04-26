#!/bin/bash

MODE=$1

if [ "$MODE" == "defensive" ]; then
    echo "[+] Defensive mode..."

    sudo ufw --force reset
    sudo ufw default deny incoming
    sudo ufw default allow outgoing
    sudo ufw enable

    sudo aa-enforce /etc/apparmor.d/*

elif [ "$MODE" == "lab" ]; then
    echo "[+] Lab mode..."

    sudo ufw --force reset
    sudo ufw default deny incoming
    sudo ufw default allow outgoing

    sudo ufw allow 22
    sudo ufw allow 80
    sudo ufw allow 443
    sudo ufw allow 8080

    sudo ufw enable

    sudo aa-complain /etc/apparmor.d/*

else
    echo "Usage: mode_switch.sh [defensive|lab]"
fi
