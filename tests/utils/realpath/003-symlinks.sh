# needs: symlinks
mkdir -p r/s
ln -s r/s link
ln -s /nonexistent/zz dangling
realpath link | sed "s|$PWD|PWD|"
realpath -s link/../r | sed "s|$PWD|PWD|"
realpath link/.. | sed "s|$PWD|PWD|"
realpath -e dangling
echo "rc=$?"
realpath -m dangling | sed 's|^/[a-z]/|/|'
realpath dangling
