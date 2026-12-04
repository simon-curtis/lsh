mkdir t
: > t/a
: > t/b
find t -type f -print0 | tr '\0' '\n' | sort
find t -type f -print0 | xargs -0 -n1 echo F | sort
