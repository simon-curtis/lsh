# a substitution passed to a function as a path
show() { while read -r l; do echo "got $l"; done < "$1"; }
show <(echo through)
[ -e <(true) ] && echo exists
show <(printf "a\nb\n")
