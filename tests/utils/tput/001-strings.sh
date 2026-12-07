export TERM=xterm-256color
for cap in sgr0 bold dim smul rmul rev smso rmso blink sitm ritm invis civis cnorm cvvis sc rc smcup rmcup home cuu1 cuf1 cub1 el el1 ed ri il1 dl1 dch1 smam rmam op hts tbc bel cr; do
    printf '%s ' "$cap"
    tput "$cap" | cat -v
    echo
done
