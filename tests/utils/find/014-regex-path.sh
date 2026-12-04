mkdir -p t/a/b
touch t/a/b/x.c t/a/y.c t/z.h
find t -path 't/a/*' -name '*.c' | sort
find t -path '*/b' -prune -o -name '*.c' -print | sort
find t \! -path '*a*' | sort
