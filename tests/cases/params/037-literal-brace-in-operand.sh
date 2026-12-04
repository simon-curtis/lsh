# a { inside ${...} is literal, so the first } closes the expansion
x="a{b}c"
echo "${x%%{*}" "${x#*{}"
y="p<q"
echo "${y%%[<{().[]*}"
echo ${x/{/X}
echo "${x/{b\}/Z}"
echo "${x:-{a}}"
echo ${z:-{a\}}
