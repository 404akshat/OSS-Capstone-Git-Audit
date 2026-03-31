#!/bin/bash
###############################################################################
# Script 2: FOSS Package Inspector
# Purpose: Verifies installation of the chosen FOSS tool and explains its role.
# Logic: Uses dpkg-query to fetch metadata and a case statement for logic.
###############################################################################

# Define the target package (Git) as per the capstone choice
PACKAGE_NAME="git"

echo "[Phase 1] Auditing System for: $PACKAGE_NAME"

# Check if the package is installed using the Debian package manager (dpkg)
# Redirecting output to /dev/null to keep the UI clean if not found
if dpkg -s $PACKAGE_NAME &>/dev/null; then
    echo "STATUS: $PACKAGE_NAME is verified and installed on this Linux host."
    echo "----------------------------------------------------------"
    
    # Extract specific metadata: Version, License (via Summary), and Description
    # head -n 5 ensures we don't overflow the report screen
    dpkg-query -W -f='Package: ${Package}\nVersion: ${Version}\nSummary: ${Description}\n' $PACKAGE_NAME | head -n 5
    
    echo "----------------------------------------------------------"
    
    # --- CASE STATEMENT LOGIC ---
    # This section provides the philosophical 'Why' for the audit
    case $PACKAGE_NAME in
        "git")
            echo "PHILOSOPHY: Git is the bedrock of modern FOSS, enabling 
            massive-scale collaboration without centralized authority."
            ;;
        "vlc")
            echo "PHILOSOPHY: VLC is a student-born project that liberated 
            media playback from proprietary codec restrictions."
            ;;
        "mysql")
            echo "PHILOSOPHY: MySQL democratized data storage for the early web."
            ;;
        *)
            echo "PHILOSOPHY: This open-source tool supports the digital commons."
            ;;
    esac
else
    # Failure branch: Informs the user how to resolve the missing dependency
    echo "ALERT: $PACKAGE_NAME is NOT found. Please use 'sudo apt install $PACKAGE_NAME'."
fi