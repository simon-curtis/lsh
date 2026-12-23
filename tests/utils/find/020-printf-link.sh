# needs: symlinks
mkdir -p t/a
touch t/a/x
ln -s a/x t/link
find t -printf '%p|%f|%h|%P|%d|%y\n' | sort
find t -type l -printf '%f %l %Y\n' | sort
