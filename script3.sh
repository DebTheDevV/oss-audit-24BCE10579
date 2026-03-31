#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Debadrita Pal| Course: Open Source Software

# --- Array of important Linux system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib")

echo "========================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "  Run at: $(date '+%Y-%m-%d %H:%M:%S')"
echo "========================================================"
echo ""
printf "  %-18s %-12s %-20s %-6s\n" "DIRECTORY" "SIZE" "PERMISSIONS" "OWNER"
echo "  ---------------------------------------------------------------"

# --- for loop: iterate over each directory in the DIRS array ---
for DIR in "${DIRS[@]}"; do

    # --- if-then-else: only process directories that actually exist ---
    if [ -d "$DIR" ]; then

        # ls -ld gets info on the directory itself (not its contents)
        # awk '{print $1}' extracts column 1 = permission string
        # awk '{print $3}' extracts column 3 = owner username
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')

        # du -sh: disk usage, -s = summary only, -h = human readable
        # cut -f1 takes just the size column (before the tab)
        # 2>/dev/null hides permission errors we cannot read
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        printf "  %-18s %-12s %-20s %-6s\n" "$DIR" "${SIZE:-n/a}" "$PERMS" "$OWNER"

    else
        # Directory does not exist on this system
        printf "  %-18s %s\n" "$DIR" "[not found on this system]"
    fi

done

echo ""
echo "--------------------------------------------------------"
echo "  PYTHON DIRECTORIES ON THIS SYSTEM"
echo "--------------------------------------------------------"
echo ""

# --- Check Python-specific directories ---
# These are the standard locations Python uses on Ubuntu/Debian
PYTHON_DIRS=(
    "/usr/lib/python3"
    "/usr/lib/python3.10"
    "/usr/lib/python3.11"
    "/usr/lib/python3.12"
    "/usr/local/lib"
    "/home/$USER/.local/lib"
)

FOUND=0

# --- for loop over Python directories ---
for PYDIR in "${PYTHON_DIRS[@]}"; do

    # --- if-then: only report directories that actually exist ---
    if [ -d "$PYDIR" ]; then
        PERMS=$(ls -ld "$PYDIR" | awk '{print $1}')
        OWNER=$(ls -ld "$PYDIR" | awk '{print $3":"$4}')
        SIZE=$(du -sh "$PYDIR" 2>/dev/null | cut -f1)

        echo "  Directory  : $PYDIR"
        echo "  Permissions: $PERMS"
        echo "  Owner      : $OWNER"
        echo "  Size       : ${SIZE:-n/a}"
        echo ""
        FOUND=1
    fi
done

# --- if no Python dirs found, ask Python itself ---
if [ $FOUND -eq 0 ]; then
    echo "  No standard Python dirs found. Asking Python directly:"
    python3 -c "import sys; [print('  ' + p) for p in sys.path if p]" 2>/dev/null \
        || echo "  python3 not found — install with: sudo apt install python3"
fi

echo "========================================================"

