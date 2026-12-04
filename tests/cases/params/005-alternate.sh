# ${x:+word} and ${x+word}
unset u; e=; s=v
echo "[${u:+a}] [${e:+a}] [${s:+a}]"
echo "[${u+a}] [${e+a}] [${s+a}]"
printf '<%s>\n' ${s:+-f "$s x"}
printf '<%s>\n' x ${u:+"$u"}
