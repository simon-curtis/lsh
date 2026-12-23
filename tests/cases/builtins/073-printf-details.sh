# printf: %n, flags, incomplete formats, escapes without digits and how options are refused
report() { sed 's/^.*printf: //'; }
printf 'abc%nd%n\n' first second; echo "$first $second"
printf "%'d %'.2f %'15d|\n" 1234567 1234567.891 1234567
printf '%#q %#q\n' 'a b' "it's"
printf '%()T' 0 | wc -c | tr -d ' '
printf 'left%5' 2>&1 | report; printf 'left%' >/dev/null 2>&1; echo "status $?"
printf '%(%F)d\n' 0 2>&1 | report
printf 'one\n%d\ntwo\n' x 2>&1 | report
printf '\x \u|\n' 2>&1 | report
printf 'a\cb \% \n' 2>&1 | report
printf '%b|' '\101' '\0101' '\08' 'end\c' no; echo
printf '\400\n' | od -An -c; echo $'\400'x
printf -vname '%s' joined; echo "$name"
printf -v 'list[2]' element; echo "${list[2]}"
printf -v 1x value 2>&1 | report; printf -v 1x value 2>/dev/null; echo "status $?"
printf 2>&1; echo "status $?"
