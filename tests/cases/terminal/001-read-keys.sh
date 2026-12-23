# needs: terminal
# Runs the script on standard input at a terminal of its own, and types $1 once its first prompt shows, which ends in `?`. Ctrl+C works there even where the test itself runs with it ignored.
at_terminal() {
    { cat; echo 'stty -a | grep -Eo -- "-?(icanon|echo) "'; } > script
    coproc typist { script -qec "env --default-signal=INT,QUIT $BASH ./script" /dev/null; }
    exec 8<&${typist[0]} 9>&${typist[1]}
    local shown
    IFS= read -r -d '?' -u 8 shown
    printf '%s?' "${shown//$'\r'}"
    printf "$1" >&9
    tr -d '\r' <&8
    exec 8<&- 9>&-
    wait
}
echo silent
at_terminal 'abc\n' <<< 'read -s -p "password? " word; echo "[$word]"'
echo one key
at_terminal 'a' <<< 'read -n 1 -p "key? " word; echo "[$word]"'
echo one silent key
at_terminal 'a' <<< 'read -sn1 -p "key? " word; echo "[$word]"'
echo exact
at_terminal 'a\n' <<< 'read -N 2 -p "keys? " word; echo "[$word]"'
echo delimiter
at_terminal 'ab:' <<< 'read -d : -p "keys? " word; echo "[$word]"'
echo two bytes
at_terminal '\303\251' <<< 'LC_ALL=C.UTF-8; read -n 1 -p "key? " word; echo "[${#word}]"'
echo another descriptor
at_terminal 'abc\n' <<< 'exec 3</dev/tty; read -s -u 3 -p "keys? " word </dev/null; echo "[$word]"'
echo redirected
at_terminal 'a' <<< 'echo piped | { read -n 1 -p "key? " word </dev/tty; echo "[$word]"; cat; }'
