#!/bin/bash

if [ -z "$(which convert)" ] || [ -z "$(which pngcrush)" ]; then
    echo "Please install imagemagick and pngcrush"
    exit 1
fi

svg_source() {
    if [ "$1" = "mono" ]; then
        sed 's/#181818/#595959/; s/#167c80/white/; s/#c62828/white/' $2
    else
        cat $2
    fi
}

for DENSITY in ${@:-mdpi:160 hdpi:240 xhdpi:320 xxhdpi:480 xxxhdpi:640 mono:240}; do
    DPI=$(echo $DENSITY | cut -f1 -d ':')
    WIDTH=$(echo $DENSITY | cut -f2 -d ':')

    rm $DPI/battery_fail.png
    rm $DPI/battery_scale.png

    for SVG in svg/*.svg; do
        PNG="$DPI/$(basename $SVG | cut -f1 -d '.').png"
        svg_source $DPI $SVG | convert -density $WIDTH -resize ${WIDTH}x${WIDTH} svg:- png24:$PNG
    done

    SCALEFILE="$DPI/battery_scale.png"
    SCALEFILES="$(ls $DPI/battery_scale_*.png)"
    FRAMES="$(ls -l $SCALEFILES | wc -l)"
    SCALEHEIGHT=$(($WIDTH * $FRAMES))

    convert -size ${WIDTH}x${SCALEHEIGHT} canvas:black $SCALEFILES -fx "u[j%$FRAMES+1].p{i,int(j/$FRAMES)}" png24:$SCALEFILE.tmp
    pngcrush -text b "Frames" "$FRAMES" $SCALEFILE.tmp $SCALEFILE
    rm $SCALEFILES $SCALEFILE.tmp
done
