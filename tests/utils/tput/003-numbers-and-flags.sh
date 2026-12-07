export TERM=xterm-256color
unset COLUMNS LINES
tput colors
tput it
tput pairs
tput longname
echo
COLUMNS=100 LINES=30 tput cols lines
tput cols </dev/null 2>/dev/null | cat
tput am
echo "am=$?"
tput hc
echo "hc=$?"
tput bogus 2>&1
echo "bogus=$?"
tput setaf x 2>&1 | cat -v
echo
tput 2>/dev/null
echo "none=$?"
printf 'bold\nsetaf 3\n' | tput -S | cat -v
echo
