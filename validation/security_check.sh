#!/bin/bash

LOG_DIR="$HOME/linux-harden-global/logs"
mkdir -p "$LOG_DIR"


REPORT="$LOG_DIR/report.txt"

echo "==== REPORT ====" > "$REPORT"

echo "Kernel:" > "$LOG_DIR/report.txt"
uname -r >> "$LOG_DIR/report.txt"

echo "AppArmor:" >> "$LOG_DIR/report.txt"
sudo aa-status >> "$LOG_DIR/report.txt"

echo "Open Ports:" >> "$LOG_DIR/report.txt"
ss -tuln >> "$LOG_DIR/report.txt"

echo "Firewall:" >> "$LOG_DIR/report.txt"
sudo ufw status verbose >> "$LOG_DIR/report.txt"

echo "Running Lynis..." >> "$LOG_DIR/report.txt"
sudo lynis audit system >> "$LOG_DIR/report.txt"

echo "Running Fail2Ban..." >> "$LOG_DIR/report.txt"
sudo fail2ban-client status >> "$LOG_DIR/report.txt"
