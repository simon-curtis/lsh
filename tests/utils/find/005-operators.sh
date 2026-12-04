mkdir -p t/a
: > t/a/x.txt
: > t/a/y.log
: > t/z.txt
find t ! -name '*.txt' -type f
find t -not -type d -not -name 'y*' | sort
find t \( -name x.txt -o -name y.log \) | sort
find t -type f -a -name 'z*'
find t -name a -prune -o -print | sort
find t -name a -prune -o -type f -print
find t -name x.txt -print , -name y.log -print | sort
