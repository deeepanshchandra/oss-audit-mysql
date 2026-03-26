#!/bin/bash
# ==============================================================================
# Script Name: 01_system_identity.sh
# Author: Deepansh Chandra
# Purpose: Displays OS distribution, kernel, user, home dir, uptime, and date.
# ==============================================================================

echo "========================================"
echo "      SYSTEM IDENTITY REPORT            "
echo "      Author: Deepansh Chandra          "
echo "========================================"

# 1. Distribution & Kernel
DISTRO=$(grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2)
KERNEL=$(uname -r)
echo "Distribution : $DISTRO"
echo "Kernel Ver.  : $KERNEL"

# 2. User Context (ADDED FOR RUBRIC: Home Directory)
CURRENT_USER=$(whoami)
HOME_DIR=$HOME
echo "Active User  : $CURRENT_USER"
echo "Home Direct. : $HOME_DIR"

# 3. Time Metrics (ADDED FOR RUBRIC: Current Date/Time)
UPTIME=$(uptime -p)
CURRENT_DATE=$(date +"%A, %B %d, %Y %T")
echo "System Time  : $CURRENT_DATE"
echo "Uptime       : $UPTIME"

# 4. OS License 
echo "OS License   : GNU General Public License (GPL) v2"
echo "========================================"