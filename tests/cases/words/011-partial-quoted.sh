# splitting joins literal text onto the first and last fields
x='  b c  '
printf '<%s>\n' a${x}d
printf '<%s>\n' a"${x}"d
y='m n'
printf '<%s>\n' "p q"${y}"r s"
