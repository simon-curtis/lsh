# exit inside a function ends the script
die() { echo "error: $*"; exit 3; }
[ -f nothing ] || die "missing file"
echo not-reached
echo also-not-reached
