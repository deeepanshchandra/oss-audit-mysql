#!/bin/bash
# ==============================================================================
# Script Name: 02_package_inspector.sh
# Purpose: Checks installation status of key FOSS packages using a case statement.
# ==============================================================================

echo "Initiating FOSS Package Inspection..."
echo "----------------------------------------"

# We will check for MySQL and a couple of related LAMP stack tools
PACKAGES=("mysql-server" "apache2" "php")

for PKG in "${PACKAGES[@]}"; do
    # Check if the package is installed using dpkg
    if dpkg -l | grep -qw "$PKG"; then
        STATUS="INSTALLED"
    else
        STATUS="NOT INSTALLED"
    fi

    # Case statement to print the purpose of the software
    case $PKG in
        "mysql-server")
            echo "[$STATUS] MySQL: The open-source relational database management system."
            ;;
        "apache2")
            echo "[$STATUS] Apache: The open-source HTTP web server."
            ;;
        "php")
            echo "[$STATUS] PHP: The open-source server-side scripting language."
            ;;
        *)
            echo "[$STATUS] $PKG: Unknown package purpose."
            ;;
    esac
done
echo "----------------------------------------"