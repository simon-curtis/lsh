# extended patterns work in [[ == ]]
[[ foobar == @(foo|baz)bar ]] && echo at
[[ 123 == +([0-9]) ]] && echo digits
[[ abc == !(*.txt) ]] && echo not-txt
[[ color == colo?(u)r && colour == colo?(u)r ]] && echo optional
[[ ab == *(x) ]] || echo no
