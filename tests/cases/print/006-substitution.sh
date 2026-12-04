# declare -f prints these functions as bash does, and the printed text defines them again
f01_comsub() { x=$(date); y=$( a ); echo $(echo a | tr a b) "$(cd /; pwd)"; }
f02_procsub() { diff <(ls -l) >(cat); cat <( a; b ); }
f03_comsub_compound() { x=$(if a; then b; fi; for i in 1; do c; done; while x; do :; done; case a in b) c;; esac; { a; b; }; (c); f() { :; }); }
f04_comsub_paren() { x=$( (a) ); y=$(a && b || c); z=$(a & b); }
f05_arith_sub() { echo $((1 + 2)) $(( x * (y - 1) )) $((a[1]+$b)); }
f06_comsub_nested() { echo "$(echo "$(date)")"; x=$(a $(b) "$(c)"); }
f07_comsub_heredoc() { z=$(cat <<EOF
q
EOF
); }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
