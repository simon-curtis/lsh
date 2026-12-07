# path appends existing directories once, each made absolute and tilde-expanded
mkdir -p one two three
printf '%s\n' 'path one' 'path ./two' 'path one two' 'path ~/three' 'path | tail -n 3' 'path | grep -c "/one$"' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
