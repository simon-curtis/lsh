mkdir -p t/a
: > t/a/x
: > t/y
find t -type f -exec echo got {} \; | sort
find t -type f -exec echo {} + | tr ' ' '\n' | sort
find t -type f -exec test -s {} \; -print
find t -name y -exec sh -c 'echo "[$1]"' _ {} \;
find t -name x -execdir pwd \; | sed 's|.*/||'
