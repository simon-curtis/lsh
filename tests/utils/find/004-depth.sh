mkdir -p t/a/b/c
: > t/a/b/c/f
find t -maxdepth 2 | sort
find t -mindepth 3 | sort
find t -mindepth 1 -maxdepth 1
find t -depth
