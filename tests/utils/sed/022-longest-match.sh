# the longest match wins, and back-references work in both kinds of pattern
echo ab | sed -E 's/a|ab/X/'
echo foobar | sed 's/foo\|foobar/X/'
echo abab-abab | sed -E 's/(ab)\1/[\1]/2'
echo 'one one two' | sed 's/\([a-z]*\) \1/\1/'
printf 'a\na\nb\n' | sed '$!N; /^\(.*\)\n\1$/!P; D'
echo aXbxc | sed -E 's/(x)B\1/-/I'
echo 'A\x' | sed 's/\x41/a/; s/[\x5c]/b/'
echo a | sed -E 's/*a/x/' 2>/dev/null || echo "status $?"
