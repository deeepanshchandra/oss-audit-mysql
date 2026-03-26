#!/bin/bash
# ==============================================================================
# Script Name: 01_system_identity.sh
# Purpose: Displays OS distribution, kernel version, active user, uptime, and OS license.
# ==============================================================================

echo "========================================"
echo "      SYSTEM IDENTITY REPORT            "
echo "========================================"

# 1. Distribution Name (Extracting PRETTY_NAME from os-release)
DISTRO=$(grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2)
echo "Distribution : $DISTRO"

# 2. Kernel Version
KERNEL=$(uname -r)
echo "Kernel Ver.  : $KERNEL"

# 3. Current User
CURRENT_USER=$(whoami)
echo "Active User  : $CURRENT_USER"

# 4. System Uptime
UPTIME=$(uptime -p)
echo "Uptime       : $UPTIME"

# 5. OS License (Linux Kernel is always GPL)
echo "OS License   : GNU General Public License (GPL) v2"
echo "========================================"