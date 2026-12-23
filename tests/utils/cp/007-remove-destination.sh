# needs: symlinks
printf 'one\n' > a
ln -s a link
printf 'two\n' > b
cp --remove-destination b link
cat a
test -L link || echo replaced
cat link
