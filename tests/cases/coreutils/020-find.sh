# find -name -type -maxdepth
mkdir -p t/a/b t/c
touch t/x.c t/a/y.c t/a/b/z.h t/c/w.txt
find t -name '*.c' | sort
find t -type d | sort
find t -maxdepth 1 | sort
find t -maxdepth 2 -type f -name '*.c' -print | sort
find missing 2>/dev/null; echo $?
