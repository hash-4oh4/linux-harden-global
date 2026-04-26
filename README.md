
# Custom Security-Centric Linux Platform with Automated Build Infrastructure, Kernel-Level Hardening, and CIS-Aligned Secure Deployment

Custom Security-Centric Linux Platform with Automated Build Infrastructure, Kernel-Level Hardening, and CIS-Aligned Secure Deployment focuses on designing and implementing a secure, reproducible, and compliance-oriented Linux operating system environment. The primary objective is to move beyond traditional post-installation hardening approaches and instead embed security controls directly into the system design and build process.
## Prerequisites
- Arch Linux installed (minimal or standard) 
- Internet connection User with sudo privileges 
- System booted in UEFI mode (recommended)


## Installation

To deploy this in your system

```bash
  https://github.com/hash-4oh4/linux-harden-global 
  cd linux-harden-global
```
Make Scripts Executable

```bash
  chmod +x scripts/.sh cis/.sh validation/*.sh (use sudo previlage if denied access)
```
Run Scripts

```bash
  bash scripts/setup_full.sh
  bash scripts/build.sh
```
## Deployment

Verify Deployment

```bash
  sudo ufw status
  sudo aa-status ss -tuln cat logs/report.txt
```
Mode Switch 
```bash
  bash scripts/mode_switch.sh defensive >> Defensive Mode enabling total security lockdown
  bash scripts/mode_switch.sh lab >> Controlled Testing enabling temorary security relaxation
```
## Features

- Hardened kernel configuration
- CIS-aligned security policies
- Active firewall and intrusion prevention
- Automated validation and reporting


## Authors

- [Salimul Hashir](https://www.github.com/hash-4oh4)
- [Hariharan P](https://www.github.com)

