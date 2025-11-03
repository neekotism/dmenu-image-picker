#!/bin/bash

cd ~/Emojis

selected_image=$(ls *.png *.jpg *webp | dmenu -p "Select an image:")

if [ -n "$selected_image" ]; then
    xclip -selection clipboard -t image/png -i "$selected_image"
fi
