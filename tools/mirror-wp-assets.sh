#!/bin/bash
# Copies the files the new pages still load from the old WordPress site
# (logos, favicon, headshots, hero image/video, Form CRS and portal PDFs)
# into this repo at the SAME paths, so every existing URL keeps working
# after the domain points at the new site. Run once, BEFORE the DNS cutover,
# while smallwoodassociates.com still serves WordPress.
set -euo pipefail
cd "$(dirname "$0")/.."
grep -hoE 'https://smallwoodassociates\.com/wp-content/[^"'"'"' )<>]*' *.html | sort -u | while read -r url; do
  path="${url#https://smallwoodassociates.com/}"
  mkdir -p "$(dirname "$path")"
  [ -s "$path" ] && { echo "have  $path"; continue; }
  curl -fsSL --max-time 300 -o "$path" "$url" && echo "saved $path"
done
