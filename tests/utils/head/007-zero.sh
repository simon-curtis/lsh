printf 'a\0b\0c\0' | head -z -n 2 | od -c
printf 'a\nb' | head -n 5 | od -c
