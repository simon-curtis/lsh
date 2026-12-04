# wc -l -w -c from stdin and from files
printf 'one two\nthree\n' > f
wc -l < f | tr -d ' '
wc -w < f | tr -d ' '
wc -c < f | tr -d ' '
wc -l f
printf 'no newline' | wc -l | tr -d ' '
