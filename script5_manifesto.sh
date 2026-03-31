#!/bin/bash
# Script 5: Open Source Manifesto Generator

echo "======================================"
echo "   Open Source Manifesto Generator    "
echo "======================================"

echo "Welcome! Let's build your Open Source Manifesto."

read -p "1. What is your name? : " USER_NAME
read -p "2. Why do you believe Open Source is important? : " REASON
read -p "3. Which open-source project inspires you the most? (e.g., Python, Linux) : " PROJECT
read -p "4. What is one personal goal you have for contributing to Open Source? : " GOAL

MANIFESTO_FILE="manifesto.txt"

echo "--------------------------------------" > "$MANIFESTO_FILE"
echo "        MY OPEN SOURCE MANIFESTO      " >> "$MANIFESTO_FILE"
echo "--------------------------------------" >> "$MANIFESTO_FILE"
echo "Author: $USER_NAME" >> "$MANIFESTO_FILE"
echo "Date: $(date +%Y-%m-%d)" >> "$MANIFESTO_FILE"
echo "" >> "$MANIFESTO_FILE"
echo "I believe Open Source is important because:" >> "$MANIFESTO_FILE"
echo "\"$REASON\"" >> "$MANIFESTO_FILE"
echo "" >> "$MANIFESTO_FILE"
echo "I am deeply inspired by the $PROJECT project, because it shows what a community can build together." >> "$MANIFESTO_FILE"
echo "" >> "$MANIFESTO_FILE"
echo "My personal contribution goal is:" >> "$MANIFESTO_FILE"
echo "$GOAL" >> "$MANIFESTO_FILE"
echo "--------------------------------------" >> "$MANIFESTO_FILE"

echo -e "\nDone! Your personal manifesto has been generated and saved to: $MANIFESTO_FILE"
cat "$MANIFESTO_FILE"
echo "======================================"
