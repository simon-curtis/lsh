# a redirection written on a function definition applies at each call
log() { echo "$1"; } >> logfile
log one
log two
echo --
cat logfile
f() { cat; } <<EOF
from definition
EOF
f
