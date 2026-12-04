echo '/usr/local/bin' | sed 's/\//\\/g'
echo 'a.b.c' | sed 's/\./-/g'
echo 'a*b' | sed 's/*/x/'
echo 'a^b$c' | sed 's/b\$/X/;s/a^/Y/'
echo 'tab here' | sed 's/ /\t/' | od -c | head -1
echo 'x' | sed 's/x/a\nb/'
echo 'a[b]c' | sed 's/[][]//g'
echo 'one two' | sed 's/[[:space:]]/_/'
