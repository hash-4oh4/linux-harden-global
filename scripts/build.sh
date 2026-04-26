#!/bin/bash

cd "$HOME/linux-harden-global"

echo "===== SECURITY BUILD START ====="



bash scripts/system_hardening.sh
bash cis/apply_cis.sh
bash validation/security_check.sh

echo "===== BUILD COMPLETE ====="
