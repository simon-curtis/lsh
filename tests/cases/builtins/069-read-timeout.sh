sleep 1 | { read -t 0.3 line; echo "$? [$line]"; }
{ printf 'one two'; sleep 1; } | { first=old second=old; read -t 0.4 first second; echo "$? [$first] [$second]"; }
{ printf 'one two'; sleep 1; } | { read -t 0.4 -a list; echo "$? ${#list[@]} ${list[1]}"; }
{ printf 'one two'; sleep 1; } | { read -t 0.4; echo "$? [$REPLY]"; }
{ printf 'one'; sleep 1; } | { read -t 0.4 -N 5 line; echo "$? [$line]"; }
{ printf 'one'; sleep 1; } | { read -t 9 -n 3 line; echo "$? [$line]"; }
{ printf '2+3'; sleep 1; } | { declare -i number; read -t 0.4 number; echo "$? $number"; }
