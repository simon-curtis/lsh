printf 'a b STOP c\n' | xargs -E STOP echo
printf 'a b\n' | xargs -t echo 2>&1
