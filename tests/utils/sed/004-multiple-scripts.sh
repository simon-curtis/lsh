printf 'a\nb\nc\n' > f
sed -e 's/a/A/' -e 's/b/B/' f
sed 's/a/A/;s/c/C/' f
sed '
s/a/1/
s/b/2/
' f
printf 's/c/3/\n2d\n' > script
sed -f script f
