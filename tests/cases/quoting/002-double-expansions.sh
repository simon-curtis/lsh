# double quotes expand $ and `` but not globs, braces or tilde
x=val
touch f1 f2
echo "$x ${x}s $(echo sub) `echo back` $((2+3))"
echo "* ? [f1] {a,b} ~"
printf '<%s>\n' "$x  $x"
