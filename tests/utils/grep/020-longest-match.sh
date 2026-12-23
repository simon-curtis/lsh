# the longest match wins, and each pattern numbers its own groups
echo foobar | grep -oE 'foo|foobar'
echo foobar | grep -o -e foo -e foobar
printf 'abab\nabba\nxyxy\n' | grep -E '^(ab|xy)\1$'
printf 'aa\nbb\nab\n' | grep -e '\(a\)\1' -e '\(b\)\1'
echo 'foo-foobar foo' | grep -ow 'foo[a-z]*'
echo 'user users user2 user' | grep -ow user
printf 'a\naa\naaa\n' | grep -xE 'a|aa'
echo 'a{x' | grep -oE 'a{x'
grep -E '(a' /dev/null 2>/dev/null || echo "status $?"
