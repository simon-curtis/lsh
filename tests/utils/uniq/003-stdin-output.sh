printf 'a\na\nb' | uniq
printf 'x\nx\n' > f
uniq f out
cat out
printf 'a\0a\0b\0' | uniq -z | od -c
