# < and > compare strings
[ a \< b ]; echo $?
[ b \> a ]; echo $?
[[ abc < abd ]]; echo $?
[[ B < a ]]; echo $?
[[ 10 < 9 ]]; echo $?
[[ b < a ]]; echo $?
