printf 'a\0b c\0' | xargs -0 -n1 echo X
printf 'a,b,c' | xargs -d, -n1 echo X
printf 'a\nb c\n' | xargs -d '\n' -n1 echo X
