# test disambiguates by argument count
test -f = -f && echo three
test ! -f nothing && echo neg
x='!'
[ "$x" = '!' ] && echo bang
x='('
[ "$x" = '(' ] && echo paren
x=-n
[ -z "$x" ] || echo dash-n
