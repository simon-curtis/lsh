printf 'one\ntwo\nthree\n' | rev
printf '\n\n' | rev | od -c
printf 'a' > f1
printf 'b\n' > f2
rev f1 f2
