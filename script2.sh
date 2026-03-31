#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Debadrita Pal| Course: Open Source Software


# the package we are auditing 
PACKAGE="python3"
echo "           FOSS PACKAGE INSPECTOR"
echo ""

# dpkg -l lists installed packages; we pipe to grep and suppress output
# The exit code tells us if it was found (0) or not (1)
if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then

    echo "  STATUS : $PACKAGE is INSTALLED on this system."
    echo ""

    #get version using command substitution
    VERSION=$(python3 --version 2>&1)
    echo "  VERSION : $VERSION"

    #get the install path
    LOCATION=$(which python3)
    echo "  PATH    : $LOCATION"

    echo ""
    echo "  PACKAGE DETAILS (from dpkg):"
    echo "  ----------------------------"

    # Use dpkg -l and pipe through grep to filter key fields
    dpkg -l "$PACKAGE" | grep "^ii" | awk '{print "  Package: "$2"  Version: "$3}'

    echo ""
    echo "  FULL INFO (from dpkg -s):"
    echo "  ----------------------------"
    dpkg -s "$PACKAGE" 2>/dev/null | grep -E '^(Package|Version|Architecture|Maintainer|Description)' \
        | awk -F': ' '{printf "  %-15s: %s\n", $1, $2}'

else
    # Package is not installed
    echo "  STATUS : $PACKAGE is NOT installed on this system."
    echo ""
    echo "  To install it, run:"
    echo "    sudo apt update"
    echo "    sudo apt install python3"
fi

echo ""
echo "--------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "--------------------------------------------------------"
echo ""

# --- case statement: print a philosophy note based on the package name ---
case $PACKAGE in
    python3|python)
        echo "  Python: born from a Christmas holiday project in 1989,"
        echo "  shared freely from day one. A language that proved"
        echo "  readability and freedom are not opposites — now the"
        echo "  most widely taught programming language on Earth."
        ;;
    httpd|apache2)
        echo "  Apache: the web server that built the open internet."
        echo "  In 1995 it powered the majority of all websites globally."
        echo "  Proof that community infrastructure outlasts any company."
        ;;
esac

echo ""

