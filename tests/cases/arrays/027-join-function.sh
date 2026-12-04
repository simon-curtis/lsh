# the join and contains idioms
join() { local IFS=$1; shift; echo "$*"; }
a=(a b c)
join , "${a[@]}"
join : "${a[@]}"
contains() { local x; for x in "${@:2}"; do [[ $x == "$1" ]] && return 0; done; return 1; }
contains b "${a[@]}" && echo has-b
contains d "${a[@]}" || echo no-d
