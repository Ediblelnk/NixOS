#!/bin/sh

file="$1"
w="$2"
h="$3"
x="$4"
y="$5"

draw() {
  kitten icat --stdin no --transfer-mode memory \
    --place "${w}x${h}@${x}x${y}" "$1" < /dev/null > /dev/tty
}

case "$(file -Lb --mime-type "$file")" in
  image/*)
    draw "$file"
    ;;
  application/pdf)
    tmp="$(mktemp --suffix=.png)"
    pdftoppm -png -f 1 -singlefile "$file" "${tmp%.png}"
    draw "$tmp"
    rm -f "$tmp"
    ;;
  text/*|application/json|application/xml|application/javascript|application/x-shellscript|inode/x-empty)
    bat --color=always --style=numbers --paging=never \
        --terminal-width "$w" --line-range ":$h" "$file"
    ;;
  *)
    file -b "$file"
    ;;
esac

exit 1 # do not cache
