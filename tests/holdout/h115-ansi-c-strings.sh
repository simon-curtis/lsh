# ANSI-C quoting, echo escapes and byte lengths
s=$'a\tb\nc\\d\'e'
printf '%s\n' "$s"
echo "len=${#s}"
printf '%s' "$s" | tr '\t\n' '__'; echo
echo $'\x48\x69 \101\102'
echo 'no\tescape'
echo -e 'one\ntwo\tthree\c ignored'
echo
echo -n 'no newline; '
echo -E 'raw\n'
echo - -- -x
echo -ne 'x\ty\n'
printf '%b|%s\n' 'q\tr' 'q\tr'
printf '100%%\n'
nl=$'\n'
list="b${nl}a${nl}c"
echo "$list" | sort | tr '\n' ' '; echo
echo $list
IFS=$'\n' read -r -d '' -a items <<< "$list"
echo "${#items[@]} ${items[1]}"
ctrl=$'\a\b\e\f\v\r'
echo "${#ctrl}"
x="double \"quoted\" \$var \\ \a"
echo "$x"
y='single "quoted" $var \'
echo "$y"
echo "mixed"'and'$'joined'\ up
[[ ~ == "$HOME" ]] && echo 'tilde is HOME'
printf '[%s]\n' "~" a~b
