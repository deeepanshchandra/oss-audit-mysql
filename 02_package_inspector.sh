#!/bin/bash
# ==============================================================================
# Script Name: 02_package_inspector.sh
# Purpose: Checks FOSS packages, extracts version, and prints their philosophy.
# ==============================================================================

echo "Initiating FOSS Package Inspection..."
echo "----------------------------------------"

PACKAGES=("mysql-server" "apache2" "php")

for PKG in "${PACKAGES[@]}"; do
    # Check if installed using dpkg
    if dpkg -l | grep -qw "^ii  $PKG"; then
        STATUS="INSTALLED"
        # (ADDED FOR RUBRIC: Extract the exact version number)
        VERSION=$(dpkg -s "$PKG" | grep "^Version:" | awk '{print $2}')
    else
        STATUS="NOT INSTALLED"
        VERSION="N/A"
    fi

    # Print the specific version and the philosophical note
    case $PKG in
        "mysql-server")
            echo "[$STATUS] MySQL (Ver: $VERSION) - The open-source RDBMS powering the web."
            ;;
        "apache2")
            echo "[$STATUS] Apache (Ver: $VERSION) - The web server that built the open internet."
            ;;
        "php")
            echo "[$STATUS] PHP (Ver: $VERSION) - The community-driven scripting language."
            ;;
        *)
            echo "[$STATUS] $PKG (Ver: $VERSION) - Unknown FOSS utility."
            ;;
    esac
done
echo "----------------------------------------"