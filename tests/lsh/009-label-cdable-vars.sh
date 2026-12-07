# shopt -s cdable_vars makes cd NAME use the value of the variable NAME, and a label comes first
mkdir -p target
export T="$PWD/target"
"$BASH" -c 'shopt -s cdable_vars; cd T; pwd' | sed "s|$PWD|.|g"
"$BASH" -c 'cd T 2>/dev/null; echo "status=$?"'
printf '%s\n' 'label T nowhere' 'shopt -s cdable_vars' 'cd T 2>/dev/null; echo "status=$?"' 'unlabel T' 'cd T; pwd' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
