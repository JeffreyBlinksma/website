#!/bin/bash

for img in ./*.{tiff,TIFF,tif,TIF}; do
    filename="$(basename "$img")"
    filename="${filename%.*}"

    echo "$filename"

    cwebp -lossless -z 9 -mt "$img" -o "$filename.webp"
    exiftool -TagsFromFile "$img" "$filename.webp"
done
