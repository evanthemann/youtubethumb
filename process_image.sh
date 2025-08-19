#!/bin/bash

# Input Arguments
input_file=$1    # Input image file
output_file=$2   # Output image file
text=$3          # Text to overlay

text=$(echo "$text" | tr '[:lower:]' '[:upper:]')

# Debugging: Print the arguments (optional)
echo "Input file: $input_file"
echo "Output file: $output_file"
echo "Text: $text"

# Check if ImageMagick's `convert` command is available
if ! command -v convert &> /dev/null; then
    echo "Error: ImageMagick is not installed."
    exit 1
fi

# Add text to the image using ImageMagick
convert -size 1820x \
    -background none -fill black -font "./NimbusSanL-Bol.otf" -pointsize 210 caption:"$text" \
    miff:- | \
    convert "$input_file" \
    -resize 1920x1080^ -extent 1920x1080 - \
    -gravity northwest -geometry +110+110 -composite \
    miff:- | \
    convert - -size 1820x \
    -background none -fill "#fdff65" -font "./NimbusSanL-Bol.otf" -pointsize 210 caption:"$text" \
    -gravity northwest -geometry +100+100 -composite \
    "$output_file"

# Check if the output file was created
if [ -f "$output_file" ]; then
    echo "Thumbnail generated successfully: $output_file"
else
    echo "Error: Failed to generate thumbnail."
fi

