# declare -f prints these functions as bash does, and the printed text defines them again
f01_if() { if true; then echo 1; fi; }
f02_if_else() { if a; then b; else c; fi; }
f03_elif() { if a; then b; elif c; then d; elif e; then f; else g; fi; }
f04_for() { for x in a b "c d"; do echo $x; done; for y; do :; done; for z in; do :; done; }
f05_arith_for() { for ((i=0;i<3;i++)); do echo $i; done; for (( i = 0 ; i < 3 ; i++ )); do :; done; for ((;;)); do break; done; }
f06_while() { while true; do break; done; until false; do break; done; while read -r l; do echo "$l"; done < file; }
f07_case() { case $1 in a|b) echo ab;; c) echo c;& d) ;;& *) echo other; esac; }
f08_case_more() { case x in esac; case "$y" in 'a'|"b"|c*) ;; (e) f;; esac; case $z in (esac) :;; esac; }
f09_select() { select x in a b; do break; done; select y; do :; done; }
f10_nested() { for x in 1 2; do if [[ $x == 1 ]]; then while :; do case $x in 1) break;; esac; done; fi; done; }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
