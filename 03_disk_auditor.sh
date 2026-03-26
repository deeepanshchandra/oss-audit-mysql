#!/bin/bash
# ==============================================================================
# Script Name: 03_disk_auditor.sh
# Purpose: Uses a for loop to report directory sizes, owners, and permissions.
# Note: Run with sudo for accurate results on /var/lib/mysql.
# ==============================================================================

# Array of critical MySQL directories
TARGET_DIRS=("/etc/mysql" "/var/lib/mysql" "/var/log/mysql")

echo "========================================"
echo "      DISK & PERMISSION AUDITOR         "
echo "========================================"

# Loop through each directory
for DIR in "${TARGET_DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Get human-readable size
        SIZE=$(sudo du -sh "$DIR" 2>/dev/null | awk '{print $1}')
        
        # Get owner and group
        OWNER=$(stat -c "%U:%G" "$DIR")
        
        # Get octal permissions (e.g., 700 or 755)
        PERMS=$(stat -c "%a" "$DIR")
        
        echo "Directory  : $DIR"
        echo "Size       : $SIZE"
        echo "Ownership  : $OWNER"
        echo "Permissions: $PERMS"
        echo "----------------------------------------"
    else
        echo "Directory $DIR does not exist on this system."
        echo "----------------------------------------"
    fi
done

