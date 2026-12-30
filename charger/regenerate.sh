#!/bin/bash

if [ -z "$(which convert)" ]; then
    echo "Please install imagemagick"
    exit 1
fi

# battery_scale.png is a rendered eclipse and has no drawing to make it from
for DENSITY in mdpi:160 hdpi:240 xhdpi:320 xxhdpi:480 xxxhdpi:640; do
    DPI=$(echo $DENSITY | cut -f1 -d ':')
    WIDTH=$(echo $DENSITY | cut -f2 -d ':')

    convert -density $WIDTH -resize ${WIDTH}x${WIDTH} svg/battery_fail.svg png24:$DPI/battery_fail.png
done
