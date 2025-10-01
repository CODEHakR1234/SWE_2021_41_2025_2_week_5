#!/bin/bash

for file in files/*; do
  filename=$(basename "$file")
  first_char=$(echo "${filename:0:1}" | tr '[:upper:]' '[:lower:]')
  dest_dir="$first_char"
  if [[ -d "$dest_dir" ]]; then
    mv "$file" "$dest_dir/"
  fi
done
