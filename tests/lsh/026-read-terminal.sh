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
echo a trap reads while read waits
at_terminal '\003' <<'END'
trap 'read -s -p "then? " -t 0.1 inner; echo "$?"' INT
read -n 1 -s -t 0.5 -p "key? " word
echo "$?"
END
echo two reads of one terminal
at_terminal '' <<'END'
(read -s -t 0.2 one < /dev/tty) &
read -sn 1 -t 0.5 -p "key? " two
echo "$?"
wait
END
echo the shell ends while a job reads
at_terminal '' <<'END'
$BASH -c '(read -s word < /dev/tty) & sleep 0.2; echo "ends? "'
END
echo a signal ends the shell from a subshell
at_terminal '' <<'END'
$BASH -c 'trap "echo bye" EXIT; read -s -p "line? " word < /dev/tty | { sleep 0.2; kill $$; }'
echo "$?"
END
echo a killed job lets go of the terminal
at_terminal 'abc\n' <<'END'
(read -s word < /dev/tty; echo no) &
sleep 0.2
kill $!
wait $!
echo "$?"
read -p 'line? ' word
echo "[$word]"
END
echo the editor
at_terminal 'x\001a\005\177z\r' <<'END'
read -s -e -p 'line? ' -i 'b c' word
echo "[$word]"
END
