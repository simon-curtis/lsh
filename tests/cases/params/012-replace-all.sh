# ${x//pat/rep} replaces every match
x='a.b.c.d'
echo "${x//./::}"
echo "${x//.}"
echo "${x//[abc]/_}"
s='a  b   c'
echo "${s// /}"
echo "${s//+( )/-}"
