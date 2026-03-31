#!/bin/bash
###############################################################################
# Script 1: System Identity Report
# Purpose: Provides a high-level overview of the Linux environment.
# Author: Akshat Sharma | Course: Open Source Software
# Date: March 2026
###############################################################################

# --- VARIABLE INITIALIZATION ---
# Using command substitution $(...) to capture real-time system data
STUDENT_NAME="Akshat Sharma"
SOFTWARE_CHOICE="Git"
KERNEL_VERSION=$(uname -r)      # Fetches the current Linux kernel release
CURRENT_USER=$(whoami)          # Identifies the active shell user
UPTIME_INFO=$(uptime -p)        # Returns system running time in pretty format
DISTRO_NAME=$(lsb_release -ds)  # Retrieves specific Ubuntu distribution name
HOME_DIR=$HOME                  # Internal bash variable for user's home path

# --- DATA DISPLAY SECTION ---
# Using echo to create a structured CLI dashboard for the audit report
echo "=========================================================="
echo "           VITyarthi: Open Source Audit Report           "
echo "=========================================================="
echo "Student Identity  : $STUDENT_NAME"
echo "Project Focus     : $SOFTWARE_CHOICE (Version Control System)"
echo "----------------------------------------------------------"
echo "Operating System  : $DISTRO_NAME"
echo "Kernel Core       : $KERNEL_VERSION"
echo "Logged-in User    : $CURRENT_USER"
echo "User Workspace    : $HOME_DIR"
echo "System Uptime     : $UPTIME_INFO"
echo "Current Timestamp : $(date)"
echo "----------------------------------------------------------"
# Philosophical note required by Unit 1 & 2 guidelines
echo "LEGAL NOTE: This system operates under the GNU GPL, 
ensuring the four freedoms of free software are upheld."
echo "=========================================================="