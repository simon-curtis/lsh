# declare -f prints these functions as bash does, and the printed text defines them again
f01_nested() { inner() { echo inner; }; function g() { :; }; g & }
function f02_keyword { echo kw; }
function f03_keyword_parens() { echo kwp; }
f04_subshell_body() ( echo sub )
f05_redirected() { echo hi; } > out 2>&1
f06_nested_redirected() { f() ( a ); g() { a; } > x 2>&1; }
f07_if_body() if true; then echo yes; fi
f08_deep() { outer() { inner() { for x in a; do { echo $x; }; done; }; }; }
printed=$(declare -f)
printf "%s\n" "$printed"
eval "$printed"
[[ $(declare -f) == "$printed" ]] && echo round-trips
