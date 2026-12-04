# testing whether any arguments were given
t() { if [ -z "$*" ]; then echo none; else echo "got $#: $*"; fi; }
t
t ''
t a b
[ $# -eq 0 ] && echo top-none
