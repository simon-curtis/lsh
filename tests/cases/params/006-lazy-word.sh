# the word is only evaluated when it is used
s=set; n=0
: ${s:-$((n=n+1))}
echo $n
unset u
: ${u:-$((n=n+1))}
echo $n
echo ${s:-$(echo side > made)}
[ -e made ] || echo no-file
echo ${u:-${s:-x}}-${u:-${u:-deep}}
