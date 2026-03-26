#!/bin/bash
# ==============================================================================
# Script Name: 05_manifesto_gen.sh
# Purpose: Interactively asks 3 questions and generates an Open Source Manifesto.
# ==============================================================================

OUTPUT_FILE="my_manifesto.txt"

echo "Welcome to the Open Source Manifesto Generator!"
echo "Please answer the following three questions:"
echo ""

# Question 1
read -p "1. What is your name? " USER_NAME

# Question 2
read -p "2. What is your favorite open-source software? " FAV_FOSS

# Question 3
read -p "3. In one sentence, why is open-source important to you? " FOSS_REASON

echo "Generating manifesto..."

# Write the inputs to a formatted text file
cat <<EOF > "$OUTPUT_FILE"
========================================
      MY OPEN SOURCE MANIFESTO
========================================
Author: $USER_NAME
Date: $(date +"%Y-%m-%d")

I stand in support of the open-source community. 
My software of choice is $FAV_FOSS because it represents 
the power of collaborative engineering.

Why open-source matters to me:
"$FOSS_REASON"

Software freedom is essential for innovation.
========================================
EOF

echo "Success! Your personalized statement has been saved to $OUTPUT_FILE."
cat "$OUTPUT_FILE"