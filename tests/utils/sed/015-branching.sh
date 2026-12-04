printf 'aaa\nb\n' > f
sed ':x;s/a/b/;tx' f
sed -n '/a/{s/a/c/;t done;p;:done;p}' f
sed 's/a/x/;T;s/$/!/' f
sed -n '/a/{p;b};p' f
sed -e ':top' -e 's/aa/a/' -e 't top' f
