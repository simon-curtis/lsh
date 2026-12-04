# {var}> allocates a descriptor
exec {fd}> f
echo via-fd >&"$fd"
exec {fd}>&-
cat f
[ "$fd" -ge 10 ] && echo high
