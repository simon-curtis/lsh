# several ways functions hand back results
by_stdout() { echo "stdout:$1"; }
by_reply()  { REPLY="reply:$1"; }
by_name()   { printf -v "$1" 'name:%s' "$2"; }
by_status() { return $(( $1 % 256 )); }
multi()     { echo "one two"; echo "three"; }

r1=$(by_stdout a)
by_reply b
by_name r3 c
echo "$r1 $REPLY $r3"
by_status 300; echo "status=$?"
by_status -1; echo "status=$?"
read -r x y <<< "$(multi)"
echo "x=$x y=$y"
mapfile -t lines <<< "$(multi)"
echo "${#lines[@]}: ${lines[1]}"
trailing=$(printf 'text\n\n\n')
echo "[$trailing] ${#trailing}"
keep=$(printf 'text\n\n'; echo x)
keep=${keep%x}
echo "${#keep}"
nested=$(echo "$(echo "$(echo "deep  spaces")")")
echo "$nested"
echo $nested
old=`echo \`echo backticks\``
echo "$old"
implicit() { false; }
implicit; echo "$?"
empty_return() { false; return; }
empty_return; echo "$?"
n=$(by_status 3); echo "sub status=$? out=[$n]"
