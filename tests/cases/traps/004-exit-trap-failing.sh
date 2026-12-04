# a failing command in the trap does not change the status
trap 'false' EXIT
echo body
true
echo end-of-body
