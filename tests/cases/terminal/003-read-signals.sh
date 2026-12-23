# needs: terminal
# Runs the script on standard input at a terminal of its own, and types $1 once its first prompt shows, which ends in `?`. Ctrl+C works there even where the test itself runs with it ignored. The kernel handles it after it has sent the signal: `noflsh` stops it from dropping what the shell has written by then, and the `^C` it may still echo is left out.
at_terminal() {
    { echo 'stty noflsh -echoctl'; cat; echo 'stty -a | /usr/bin/grep -Eo -- "-?(icanon|echo) "'; } > script
    coproc typist { script -qec "env --default-signal=INT,QUIT $BASH ./script" /dev/null; }
    exec 8<&${typist[0]} 9>&${typist[1]}
    local shown
    IFS= read -r -d '?' -u 8 shown
    printf '%s?' "${shown//$'\r'}"
    printf "$1" >&9
    tr -d '\r\003' <&8
    exec 8<&- 9>&-
    wait
}
echo Ctrl+C ends the shell, whose EXIT trap has its terminal back
at_terminal 'a\003' <<'END'
trap : INT
$BASH -c 'trap "stty -a | /usr/bin/grep -Eo -- \"-?(icanon|echo) \"" EXIT; read -sn 5 -p "keys? " word; echo no'
echo "$?"
END
echo without a trap
at_terminal '\003' <<'END'
trap : INT
$BASH -c 'read -sn 5 -p "keys? " word; echo no'
echo "$?"
END
echo by another signal
at_terminal '' <<'END'
exec 2> /dev/null
$BASH -c 'trap "stty -a | /usr/bin/grep -Eo -- \"-?(icanon|echo) \"" EXIT; (sleep 0.3; kill $$) & read -sn 5 -p "keys? " word; echo no' 2> /dev/tty
echo "$?"
END
echo a trap runs while read waits
at_terminal '\003' <<'END'
trap 'echo trapped' INT
read -n 1 -s -t 1 -p "key? " word
echo "$?"
END
echo a trap ends the shell
at_terminal '\003' <<'END'
trap : INT
$BASH -c 'trap "echo trapped; exit 3" INT; read -s -p "line? " word; echo no'
echo "$?"
END
echo the EXIT trap reads a key
at_terminal '\003' <<'END'
trap : INT
$BASH -c 'trap "read -sn 1 -t 0.2 key; echo \"\$?\"" EXIT; read -s -p "line? " word; echo no'
END
