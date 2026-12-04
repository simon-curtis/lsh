# -nt -ot -ef
touch -d '2020-01-01 00:00:00' old
touch -d '2021-01-01 00:00:00' new
[ new -nt old ] && echo nt
[ old -ot new ] && echo ot
[ old -nt new ] || echo not-nt
[ new -nt missing ] && echo nt-missing
[ missing -ot new ] && echo missing-ot
[ old -ef ./old ] && echo ef
[ old -ef new ] || echo not-ef
[[ new -nt old ]] && echo cond-nt
