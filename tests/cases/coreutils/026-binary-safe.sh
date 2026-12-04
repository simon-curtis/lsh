# external commands pass bytes through unchanged
printf 'a\tb  c\r\n\001z' > f
cat f | tr '\r\001' 'RS'
cp f g; cmp -s f g && echo
wc -c < g | tr -d ' '
