# trap ERR runs after each failing command
trap 'echo "err $?"' ERR
false
( exit 4 )
true
false || true
if false; then :; fi
! true
false && true
echo end
