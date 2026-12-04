# assignments do not word split or glob
touch g1 g2
a='x   *   y'
b=$a
c=* d=~ e=a:~
echo "$b"
echo "$c"
[ "$d" = "$HOME" ] && echo tilde-ok
[ "$e" = "a:$HOME" ] && echo colon-tilde-ok
