mkdir -p t/a/b
printf 'hi\n' > t/a/x.txt
printf 'yo\n' > t/a/b/y.TXT
: > t/z.log
find t -name '*.txt' | sort
find t -iname '*.txt' | sort
find t -name '[xz]*' | sort
find t -path '*a/b*' | sort
find t -ipath '*A/B/Y*'
