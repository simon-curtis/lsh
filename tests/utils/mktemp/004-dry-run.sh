f=$(mktemp -u -p . abc.XXXX)
case "$f" in ./abc.????) echo dry-name;; *) echo "bad $f";; esac
test -e "$f" || echo absent
d=$(mktemp -u -d)
test -e "$d" || echo absent-dir
