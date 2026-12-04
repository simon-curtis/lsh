# a status 2 test counts as false in if
if [ a -gt 1 ] 2>/dev/null; then echo yes; else echo "else $?"; fi
while [ "" -lt 1 ] 2>/dev/null; do echo no; done
echo "loop $?"
[ x -eq x ] 2>/dev/null || echo "or $?"
