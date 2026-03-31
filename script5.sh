#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Debadrita Pal| Course: Open Source Software



# An alias is a shell shortcut that maps a short word to a command.
# For eg- we could add this line to your ~/.bashrc file:
#   alias manifesto='bash ~/open_source_audit/script5_manifesto_generator.sh'
# Then just typing 'manifesto' in the terminal would run this script.
# Aliases make long or frequently-used commands easier to remember.

#Get current date using the date command
DATE=$(date '+%d %B %Y')  

#Output filename: string concatenation of prefix + whoami 
# whoami returns the current username, so each user gets a unique file
OUTPUT="manifesto_$(whoami).txt"

echo "      THE OPEN SOURCE MANIFESTO GENERATOR"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open-source philosophy statement."
echo ""

#read -p: prompt the user and store their input in a variable 
read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""
read -p "  2. In one word, what does 'freedom' mean to you?  " FREEDOM
echo ""
read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""
echo "  Generating your manifesto..."
echo ""

# Write to file using > (creates/overwrites)
# This is the first line so we use > to start fresh
echo "MY OPEN SOURCE MANIFESTO" > "$OUTPUT"

# appending more lines using >>
# Every subsequent echo uses >> so it adds to the file, not replaces it
echo "Generated on $DATE by $(whoami)" >> "$OUTPUT"
echo "========================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

#String concatenation: combine variables into a paragraph
# Variables $TOOL $FREEDOM $BUILD are embedded directly in the strings
echo "I believe that software is not just a product —" >> "$OUTPUT"
echo "it is a form of knowledge, and knowledge belongs" >> "$OUTPUT"
echo "to everyone who needs it." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Every day, I use $TOOL — a tool that exists because" >> "$OUTPUT"
echo "someone chose to give it away rather than sell it." >> "$OUTPUT"
echo "That single choice changed what I am able to do" >> "$OUTPUT"
echo "and who I am able to become." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "To me, freedom means $FREEDOM. In software, that" >> "$OUTPUT"
echo "freedom is real and tangible: the freedom to read" >> "$OUTPUT"
echo "the code on your own machine, to fix what is broken," >> "$OUTPUT"
echo "to adapt any tool to your needs, and to share what" >> "$OUTPUT"
echo "you have built with anyone in the world." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "One day I want to build $BUILD and share it freely —" >> "$OUTPUT"

echo "" >> "$OUTPUT"
echo "— $(whoami) | $DATE" >> "$OUTPUT"
echo "========================================" >> "$OUTPUT"

# --- Confirm saved and display the file using cat ---
echo "  Manifesto saved to: $OUTPUT"
echo ""
echo "  YOUR MANIFESTO:"
echo ""
cat "$OUTPUT"
echo ""
echo "  Saved as: $OUTPUT"
echo "  View anytime with: cat $OUTPUT"

