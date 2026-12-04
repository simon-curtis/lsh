printf 'a\tb\001\nc\\d\n' > f
sed -n '=' f
sed -n '$=' f
sed -n l f
printf '%080d\n' 0 | sed -n l
printf 'abcdef\n' | sed -n 'l 4'
