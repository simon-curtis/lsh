# needs: symlinks
here=$PWD
away=$(mktemp -d /tmp/lsh-relative-XXXXXX)
echo far > "$away/file"
echo near > file
mkdir -p "$away/one/two" sub
ln -sr "$away/file" "$away/one/two/up"
readlink "$away/one/two/up"
ln -sr "$away/file" sub/out
ln -sr file "$away/one/back"
ln -sr . "$away/one/folder"
cat "$away/one/two/up" sub/out "$away/one/back" "$away/one/folder/file"
for link in sub/out "$away/one/back" "$away/one/folder"; do
    [ "$link" -ef "$(realpath "$link")" ] && [ "$link" -ef "$(readlink -f "$link")" ] && echo same
done
cd "$away"
mkdir -p a/b
echo x > a/f
ln -sr a/f a/b/lf
readlink a/b/lf
cd "$here"
rm -r "$away"
