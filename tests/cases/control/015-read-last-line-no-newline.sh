# the || [ -n "$line" ] idiom reads an unterminated last line
printf 'a\nb' > f
while read -r line; do echo "$line"; done < f
echo --
while read -r line || [ -n "$line" ]; do echo "$line"; done < f
