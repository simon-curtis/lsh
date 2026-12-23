# needs: symlinks
ln -s later/ link
readlink link
mkdir later
echo text > later/file
cat link/file
mkdir -p one/two three
ln -s one/two deep
ln -s ../four deep/link
mkdir one/four
ls -A deep/link/
ln -s ../two deep/back
echo here > one/two/note
cat deep/back/note
