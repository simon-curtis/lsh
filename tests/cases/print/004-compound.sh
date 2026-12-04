# declare -f prints these functions as bash does, and the printed text defines them again
f01_group() { { a; b; } > o 2>&1; { c; }; }
f02_subshell() { ( a ); ( a; b ) | c; }
f03_arith() { (( x = 1 + 2 )); ((y++)); ((z)) && echo; }
f04_test() { [[ -n $x && -z $y ]]; [[ $x =~ ^(a|b)$ ]]; [[ a < b ]]; [[ -f x || -d y && -e z ]]; [[ ! -n x ]]; [[ x == y* ]]; [[ $a -eq 1 ]]; }
f05_test_groups() { [[ -n $x && ( $y == a* || ! -z $z ) ]]; [[ ! ( a || b ) ]]; [[ ( a || b ) && ( c || d ) ]]; }
f06_coproc() { coproc cat; coproc N { a; b; }; coproc ( x ); }
f07_time() { time a; time a | b; time ! a; ! a | b; }
f08_pipes() { a | b |& c; ! d && e || f; a || b && c; x | y | z; }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
