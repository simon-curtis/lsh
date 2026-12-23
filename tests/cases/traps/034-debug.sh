trap 'echo "<$i $BASH_COMMAND $LINENO>"' DEBUG
for i in 1 2; do
  echo $i
done
for ((i=0;i<2;i++)); do :; done
case x$i in
 x2) echo m;; esac
[[ a == b ]] || ((i+=1))
while [ $i -lt 5 ]; do i=5; done
a=1 b=2 echo "q r" 'x y' > out 2>&1
f() { echo in; }
f
eval 'echo ev'
echo 'echo src' > src
. ./src
echo a | cat
(echo sub); x=$(echo captured)
false; echo "$?"
false | true; echo "${PIPESTATUS[@]}"
trap -p DEBUG
trap - DEBUG
echo untraced
