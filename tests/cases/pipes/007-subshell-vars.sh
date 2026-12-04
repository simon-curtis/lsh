# every stage runs in a subshell so assignments are lost
v=old
echo new | read v
echo $v
n=0
printf 'a\nb\n' | while read -r l; do n=$((n+1)); echo "$l $n"; done
echo $n
echo x | { read v; echo "inside $v"; }
echo $v
