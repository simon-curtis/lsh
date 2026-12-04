printf 'foo bar\nfoobar\nbar foo\nfoo\n@foo\n' > f
grep -w foo f
grep -x foo f
grep -c -w bar f
grep -ow foo f
echo 'a a' | grep -ow a
echo 'foo@bar @baz' | grep -ow '@ba.'
