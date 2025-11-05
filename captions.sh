#!/bin/bash

# Extract caption notes from a Google Meet video call page, saved as an html file.
#
# Run this like:
# ./captions.sh input.html output.txt

input_file="$1"
output_file="$2"

# Clear previous output
> "$output_file"

grep -oP '<span class="NWpY1d">.*?</span>|<div class="ygicle VbkSUe">.*?</div>' "$input_file" | while read -r line; do
    case "$line" in
        '<span class="NWpY1d">'*'</span>')
            text="${line#<span class=\"NWpY1d\">}"
            text="${text%</span>}"
            echo "# $text" >> "$output_file"
            ;;
        '<div class="ygicle VbkSUe">'*'</div>')
            text="${line#<div class=\"ygicle VbkSUe\">}"
            text="${text%</div>}"
            echo -e "$text\n" >> "$output_file"
            ;;
    esac
done
