#!/bin/bash
###############################################################################
# Script 5: Open Source Manifesto Generator
# Purpose: Interactive tool to generate a personal philosophy statement.
# Logic: Captures user strings and writes them to a persistent text file.
###############################################################################

echo "=========================================================="
echo "         THE OPEN SOURCE MANIFESTO GENERATOR             "
echo "=========================================================="

# --- INTERACTIVE INPUT ---
# Using the 'read' command with a prompt (-p) to capture user thoughts
read -p "1. Which FOSS tool has most impacted your work? " FOSS_TOOL
read -p "2. What is the core value of open source (one word)? " CORE_VALUE
read -p "3. What would you build to help the community? " PROJECT_IDEA

# Generating metadata for the file
TIMESTAMP=$(date +'%d %B %Y')
USER_NAME=$(whoami)
FILENAME="manifesto_${USER_NAME}.txt"

# --- STRING CONCATENATION & FILE REDIRECTION ---
# Using a 'here-document' style echo to write multiple lines to a file
# '>' creates/overwrites the file; '>>' would append to it
{
    echo "TITLE: THE OPEN SOURCE MANIFESTO"
    echo "AUTHOR: $USER_NAME"
    echo "DATE: $TIMESTAMP"
    echo "----------------------------------------------------------"
    echo "I utilize $FOSS_TOOL because it represents the fundamental 
    spirit of $CORE_VALUE in software development."
    echo "My commitment to the ecosystem is to build $PROJECT_IDEA 
    and share it freely under an open-source license."
    echo "----------------------------------------------------------"
    echo "This document is a statement of intent for the OSS NGMC Course."
} > "$FILENAME"

echo "----------------------------------------------------------"
echo "SUCCESS: Your manifesto has been compiled and saved to $FILENAME."
echo "VIEWING GENERATED FILE:"
# Cat displays the final content to the terminal for the user to see
cat "$FILENAME"

# NOTE: You can create an alias to view this quickly:
# alias mymanifesto='cat ~/manifesto_akshat.txt'