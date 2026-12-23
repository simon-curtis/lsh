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
echo backspace and end of file are characters while keys come one by one
at_terminal 'a\177\004b\n' <<< 'read -s -n 5 -p "keys? " word; printf "%q\n" "$word"'
echo they edit a silent line
at_terminal 'ax\177b\n' <<< 'read -s -p "line? " word; printf "%q\n" "$word"'
echo end of file
at_terminal '\004' <<< 'read -s -p "line? " word; echo "$? [$word]"'
echo typed ahead
at_terminal 'abcdef\nghi\n' <<< 'read -s -n 1 -p "key? " one; read -s -n 2 two; read -s three; read -s four; echo "[$one] [$two] [$three] [$four]"'
echo out of time
at_terminal 'ab' <<< 'read -s -n 5 -t 0.5 -p "keys? " word; echo "$? [$word]"'
echo out of time by TMOUT
at_terminal '' <<< 'TMOUT=1; read -s -p "line? " word; echo "$? [$word]"'
echo function, subshell and command substitution
at_terminal 'a\nb\nc\n' <<'END'
ask() { local word; read -s "$@" word; echo "[$word]"; }
ask -p 'line? '
(ask)
echo "$(ask)"
END
