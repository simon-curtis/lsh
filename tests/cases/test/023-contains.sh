# the substring and membership idioms
has() { [[ " $list " == *" $1 "* ]]; }
list='alpha beta gamma'
has beta && echo yes
has bet || echo no
needle='*'
[[ 'a*b' == *"$needle"* ]] && echo literal-star
