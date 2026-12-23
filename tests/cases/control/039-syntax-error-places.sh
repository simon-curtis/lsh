# the token, the line and the text that syntax errors name
report() { sed 's/^.*\.sh: //'; }
try() { eval "$1" 2>&1 | report; }
try 'echo ('
try 'echo a | ;'
try 'echo a ;& echo'
try 'case x in a'
try 'for'
try '((1)'
try 'f() echo'
try 'echo ${ echo a'
try 'echo $(echo (); echo b'
try 'echo $(if)'
try '[[ a b ]]'
try '[[ -n ]]'
try '[[ ( a ]]'
try '[[ a &&'
try '[[ -n]]; echo'
try 'for ((1;2;3;4)); do :; done'
try 'a=(1 ; 2)'
try 'cat <<END
text'
for 1x in a; do echo no; done 2>&1 | report
[[ a<b ]] && echo smaller; [[ b> a ]] && echo greater
! ! ; echo $?; ! ; echo $?
