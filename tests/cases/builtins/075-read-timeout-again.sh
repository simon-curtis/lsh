{ echo one; sleep 1; echo two; } | {
    read -t 9 line; echo "$? $line"
    read -t 0.3 line; echo "$? [$line]"
    read -t 9 line; echo "$? $line"
    read -t 9 line; echo "$? [$line]"
}
sleep 1 | { TMOUT=0.3; read line; echo "$? [$line]"; }
{ sleep 0.6; echo late; } | { TMOUT=0.1; read -t 9 line; echo "$? $line"; }
{ sleep 0.3; echo late; } | { TMOUT=0; read line; echo "$? $line"; }
yes | tr -d '\n' | { read -t 0.3 line; echo "$? $((${#line} > 0))"; }
read -t 9 line <<< here
echo "$? $line"
if sleep 1 | read -t 0.3; then echo read; else echo none; fi
