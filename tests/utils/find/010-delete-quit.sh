mkdir -p u/a/b
: > u/a/x.txt
: > u/a/b/y.txt
: > u/keep
find u -name '*.txt' -delete
find u | sort
find u -name a -quit -print
find u -type d -print -quit
find u -empty -delete
find u | sort
