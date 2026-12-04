# while read over a redirected file keeps variables
printf 'a\nb\nc\n' > f
n=0
while read -r line; do n=$((n+1)); last=$line; done < f
echo $n $last "[$line]"
