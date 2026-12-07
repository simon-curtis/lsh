# path with no arguments prints PATH one entry per line
printf '%s\n' 'a=$(path)' 'b=$(echo "$PATH" | tr : "\n")' '[ "$a" = "$b" ] && echo same' '[ -n "$a" ] && echo listed' 'path | head -n 1 | grep -c "^/"' | "$BASH" -i 2>/dev/null
