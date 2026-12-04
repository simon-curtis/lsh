# declare -f prints these functions as bash does, and the printed text defines them again
shopt -s extglob
f01_single() { echo 'a b' 'it'\''s' '' 'x'; }
f02_double() { echo "a b" "$x" "${y}" "a\"b" "\$q" "a\$" "\$$x" "$" "$/" "\n" "a\\" "\\"; }
f03_backslash() { cut -d' ' -f1; echo \"q\" \$x a\*b a\;b \'; find . -exec cat {} \; ; contains "$p" '>' '~' '[' '}' '$' '"'; }
f04_ansi() { IFS=$'\n'; x=$'a\tb' y=$'it\'s' z=$'\x41\101'; echo $"loc"; }
f05_params() { echo $1 $@ $* $# $? $$ $! $- $0 ${10} ${#x} ${#a[@]} ${!x} ${!a[@]} ${!pre@} ${!pre*} "${a[@]}" ${a[i+1]}; }
f06_ops() { echo ${x:-d} ${x-d} ${x:=d} ${x=d} ${x:?e} ${x?e} ${x:+a} ${x+a} ${x#p} ${x##p} ${x%s} ${x%%s} ${x/a/b} ${x//a/b} ${x/#a/b} ${x/%a/b} ${x/a/} ${x:1} ${x:1:2} ${x: -1} ${x^} ${x^^} ${x,} ${x,,} ${x~~} ${x^^[ab]} ${x@Q} ${x@U}; }
f07_quoted_ops() { echo "${x:-a b}" "${x:-"a b"}" "${x:-\}}" "${x:-'q'}" "${x/a/\/}" "${x:-$y}" "${x:-${y:-z}}" ${x:-'q'} "${x#"p"}"; }
f08_mixed() { echo pre"mid"post 'a'"b"c$d"e"; echo ~ ~/x *.txt [ab]* @(a|b) !(x) x=~/y; }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
