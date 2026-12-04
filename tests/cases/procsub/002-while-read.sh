# a loop fed by < <( ) keeps its variables
n=0
while read -r l; do n=$((n+1)); last=$l; done < <(printf 'a\nb\n')
echo $n $last
echo status=$?
