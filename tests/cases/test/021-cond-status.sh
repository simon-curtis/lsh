# the status of [[ ]] and a final failing test
[[ a == a ]]; echo $?
[[ a == b ]]; echo $?
! [[ a == b ]]; echo $?
[[ -d . ]]
echo $?
[[ -d nope ]]
