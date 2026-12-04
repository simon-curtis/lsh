printf 'aaaa bbbb cccc dddd\n' | xargs -s 15 echo
printf 'one two\n' > f
xargs -a f echo got
printf 'a\n' > g
echo g | xargs cat
