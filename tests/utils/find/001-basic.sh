mkdir -p t/a/b t/c
printf 'hi\n' > t/a/x.txt
printf 'yo\n' > t/a/b/y.TXT
: > t/c/z.log
find t | sort
find t/ -maxdepth 1 | sort
find . -maxdepth 1 -name t
