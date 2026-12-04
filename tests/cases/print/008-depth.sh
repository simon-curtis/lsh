# declare -f prints these functions as bash does, and the printed text defines them again
f01_depth2() { if a; then if b; then c; else d; fi; fi; }
f02_loops2() { for x in 1; do for y in 2; do while c; do until d; do :; done; done; done; done; }
f03_groups2() { { { a; } > x; ( b; { c; } ); } 2>/dev/null; }
f04_case2() { case $a in x) case $b in y) z;; esac;; esac; }
f05_mixed2() { a && { b || c; }; ! { a; }; time { a; }; x=$(a && { b; }) ; }
f06_select2() { select x in a; do for ((i=0;i<1;i++)); do [[ -n $x ]] && (( i++ )); done; done; }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
