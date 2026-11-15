#!/bin/bash
# for i in `ls IMG*`; do
# 	convert IMG_0789.JPG -resize 2000 IMG_0789.JPG
# done;
for cmd in jhead jpegtran; do
  command -v "$cmd" >/dev/null || { echo "Error: $cmd not found (brew install jhead jpeg-turbo)"; exit 1; }
done

jhead -autorot *
jhead -n%Y-%m-%d *
jhead -ft *