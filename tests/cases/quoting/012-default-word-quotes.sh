# quoting inside the word of ${x:-word}
unset u
printf '<%s>\n' ${u:-a b}
printf '<%s>\n' ${u:-"a b"}
printf '<%s>\n' "${u:-a  b}"
printf '<%s>\n' "${u:-'single'}"
printf '<%s>\n' ${u:-'single'}
printf '<%s>\n' "${u:-"nested  dq"}" "${u:-\}}"
