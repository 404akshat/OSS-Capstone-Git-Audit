#!/bin/bash
###############################################################################
# Script 3: Disk and Permission Auditor
# Purpose: Iterates through system directories to audit security and usage.
# Logic: A for-loop processes a list of paths and extracts meta-data.
###############################################################################

# Array containing critical system directories for the audit
AUDIT_PATHS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "BEGINNING DIRECTORY SECURITY AUDIT..."
echo "----------------------------------------------------------"
echo "DIRECTORY | PERMISSIONS | OWNER | SIZE"
echo "----------------------------------------------------------"

# --- LOOPING CONSTRUCT ---
# Iterating through each path defined in the AUDIT_PATHS array
for PATH_ITEM in "${AUDIT_PATHS[@]}"; do
    # Check if the directory actually exists to prevent errors
    if [ -d "$PATH_ITEM" ]; then
        # Use 'ls -ld' to get directory info and 'awk' to pick specific columns:
        # $1 = Permissions (drwxr-xr-x), $3 = User, $4 = Group
        PERMISSIONS_DATA=$(ls -ld "$PATH_ITEM" | awk '{print $1 " | " $3 ":" $4}')
        
        # 'du -sh' calculates human-readable size; 'cut' extracts only the size field
        STORAGE_SIZE=$(du -sh "$PATH_ITEM" 2>/dev/null | cut -f1)
        
        echo "$PATH_ITEM => $PERMISSIONS_DATA | Size: $STORAGE_SIZE"
    else
        echo "WARNING: $PATH_ITEM was not found on this file system."
    fi
done

echo "----------------------------------------------------------"
# Audit specific to the chosen software (Git)
echo "AUDITING GIT LOCAL ENVIRONMENT..."
if [ -f "$HOME/.gitconfig" ]; then
    GIT_FILE_PERMS=$(ls -l "$HOME/.gitconfig" | awk '{print $1}')
    echo "Found user .gitconfig with permissions: $GIT_FILE_PERMS"
else
    echo "No local Git configuration detected in home directory."
fi