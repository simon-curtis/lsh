sleep 1.5 | { read -t 0.3 line; echo "$? [$line]"; }
{ printf 'one two'; sleep 2; } | { first=old second=old; read -t 0.7 first second; echo "$? [$first] [$second]"; }
{ printf 'one two'; sleep 2; } | { read -t 0.7 -a list; echo "$? ${#list[@]} ${list[1]}"; }
{ printf 'one two'; sleep 2; } | { read -t 0.7; echo "$? [$REPLY]"; }
{ printf 'one'; sleep 2; } | { read -t 0.7 -N 5 line; echo "$? [$line]"; }
{ printf 'one'; sleep 2; } | { read -t 9 -n 3 line; echo "$? [$line]"; }
{ printf '2+3'; sleep 2; } | { declare -i number; read -t 0.7 number; echo "$? $number"; }
{ echo one; sleep 2; echo two; } | {
    read -t 9 line; echo "$? $line"
    read -t 0.3 line; echo "$? [$line]"
    read -t 9 line; echo "$? $line"
    read -t 9 line; echo "$? [$line]"
}
sleep 1.5 | { TMOUT=0.3; read line; echo "$? [$line]"; }
{ sleep 0.6; echo late; } | { TMOUT=0.1; read -t 9 line; echo "$? $line"; }
{ sleep 0.3; echo late; } | { TMOUT=0; read line; echo "$? $line"; }
yes | tr -d '\n' | { read -t 0.3 line; echo "$? $((${#line} > 0))"; }
read -t 9 line <<< here
echo "$? $line"
if sleep 1.5 | read -t 0.3; then echo read; else echo none; fi
