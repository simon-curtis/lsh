printf 'hello world\nfoo bar foo\n' > f
sed 's/o/0/' f
sed 's/o/0/g' f
sed 's/o/0/2' f
sed 's/o/0/2g' f
sed 's|o|/|g' f
sed 's/\(hello\) \(world\)/\2 \1/' f
sed 's/foo/[&]/g' f
sed 's/x*/-/g' f
echo baaac | sed 's/a*/x/g'
