a=(1 2)
a[-5]=9; echo same line
echo "assign: $? ${a[*]}"
a[-5]+=9 || echo same line
echo "append: $?"
a[]=3; echo same line
echo "empty: $?"
a=([-1]=3); echo same line
echo "compound: $? ${a[*]}"
a+=([-3]=3); echo same line
echo "compound append: $? ${a[*]}"
declare -a b=([-1]=3); echo same line
echo "declare: $?"
echo "[${a[-5]}] $?"
echo "[${a[-5]:-default}] $?"
echo "${#a[-5]}"; echo same line
echo "length: $?"
a[1+]=3; echo same line
echo "arithmetic: $?"
echo "$((a[-5] + 7))"
((a[-5] = 4))
((a[-5]++))
echo "after arithmetic: ${!a[*]} = ${a[*]}"
read -r "a[-5]" <<< x
echo "read: $?"
printf -v "a[-5]" x
echo "printf: $?"
unset "a[-5]"
echo "unset: $?"
mapfile -O -1 a <<< x
echo "mapfile: $?"
[[ -v a[-5] ]]
echo "test: $?"
echo "${!a[*]} = ${a[*]}"
declare -A m
m[]=1; echo same line
echo "map: $? ${#m[@]}"
word=text
echo "[${word[-1]}]"
unset "word[-1]"
echo "scalar unset: $? $word"
word[-1]=new
echo "scalar assign: $? $word"
(a[-5]=1; echo same line) || echo "subshell: $?"
eval 'a[-5]=1; echo same line' || echo "eval: $?"
