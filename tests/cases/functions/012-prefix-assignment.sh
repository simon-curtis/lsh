# an assignment before a call lasts only for the call
f() { echo "V=$V"; env | grep '^V='; }
V=before
V=during f
echo "V=$V"
env | grep -c '^V='
