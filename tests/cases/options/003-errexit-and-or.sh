# set -e ignores failures before the last of && and ||
set -e
false && echo no
echo one
false || echo two
true && false || echo three
false && true
echo four
true && false
echo not-reached
