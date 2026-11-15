#!/bin/bash
# Format photos for the photos page:
#   1. rotate according to EXIF orientation (needs jpegtran)
#   2. rename to the date taken (YYYY-MM-DD.jpg, with a/b/c suffixes for same-day photos)
#   3. set the file timestamp to the date taken
set -uo pipefail  # no -e: jhead returns non-zero for harmless warnings (e.g. a photo with no EXIF date)

cd "$(dirname "$0")"

for cmd in jhead jpegtran; do
  command -v "$cmd" >/dev/null || { echo "Error: $cmd not found (run ./setup.sh or: brew install jhead jpeg-turbo)"; exit 1; }
done

shopt -s nullglob nocaseglob
photos=(*.jpg *.jpeg)
if [ ${#photos[@]} -eq 0 ]; then
  echo "No photos found."
  exit 0
fi

jhead -autorot "${photos[@]}"
jhead -n%Y-%m-%d "${photos[@]}"

# Renaming may have changed file names, so list them again
photos=(*.jpg *.jpeg)
jhead -ft "${photos[@]}"

# jhead warnings above are informational; only missing tools stop the deploy
exit 0
