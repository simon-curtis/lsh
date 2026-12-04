printf 'a "b c" d\\ e\n' | xargs -n1
printf "x 'y z'\n" | xargs -n1
printf "a 'b\n" | xargs echo 2>&1
echo "rc=$?"
