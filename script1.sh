#!/bin/bash

# Script 1: System Identity Report
# //Author: Debadrita Pal | Course: Open Source Software


# --- Variables are written here  ---
STUDENT_NAME="Debadrita Pal"       
SOFTWARE_CHOICE="Python"  # it's the software i choose


KERNEL=$(uname -r)                        
USER_NAME=$(whoami)  # Currently logged-in username
HOME_DIR=$HOME  # User home directory 
UPTIME=$(uptime -p)  # Human readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')  #   shows Formatted date 
CURRENT_TIME=$(date '+%H:%M:%S')         # shows Current time e.g. 14:35:22


# grep finds the PRETTY_NAME line, cut splits on = and removes quotes
DISTRO=$(grep '^PRETTY_NAME' /etc/os-release | cut -d= -f2 | tr -d '"')

# Display 
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY"
echo ""
echo "  Student     : $STUDENT_NAME"
echo "  Software    : $SOFTWARE_CHOICE"
echo ""
echo "  SYSTEM INFORMATION"
echo ""
echo "  OS / Distro : $DISTRO"
echo "  Kernel      : $KERNEL"
echo "  Logged in as: $USER_NAME"
echo "  Home Dir    : $HOME_DIR"
echo "  Uptime      : $UPTIME"
echo "  Date        : $CURRENT_DATE"
echo "  Time        : $CURRENT_TIME"
echo ""
echo "  OPEN SOURCE LICENSE"
echo ""
echo "  $SOFTWARE_CHOICE is released under the Python Software"
echo "  Foundation License (PSF) is a permissive open-source"
echo "  license granting all four freedoms"
echo ""
echo "  The Linux kernel on this system is covered by the"
echo "  GNU General Public License v2 (GPL v2)."
echo ""

