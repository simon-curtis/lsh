printf 'one\ntwo\n' | {
    until read -t 0 line; do sleep 0.05; done
    echo "[$line]"
    read line; echo "$line"
    read -t 0; echo "$?"
    read line; echo "$line"
}
sleep 1 | { read -t 0; echo "waiting $?"; }
: | { until read -t 0; do sleep 0.05; done; read line; echo "ended $?"; }
line=old
read -t 0 line <<< new
echo "$? $line"
read -t 0.0 line <<< new
echo "$? $line"
read -t 0 1bad <<< new
echo "$?"
read -t 0 < /dev/null
echo "null $?"
printf 'one\ntwo\n' > lines.txt
{ read -t 0; echo "$?"; read line; echo "$line"; read -t 0; read line; echo "$line"; } < lines.txt
: > lines.txt
read -t 0 < lines.txt
echo "empty $?"
rm lines.txt
read -t 0 <&-
echo "closed $?"
{ read -t 0 -u 9; echo "$?"; } 2>&1 | sed 's/^.*\.sh: //'
coproc cat
read -t 0 -u "${COPROC[0]}"; echo "coproc $?"
echo sent >&"${COPROC[1]}"
until read -t 0 -u "${COPROC[0]}"; do sleep 0.05; done
read -u "${COPROC[0]}" line; echo "$line"
