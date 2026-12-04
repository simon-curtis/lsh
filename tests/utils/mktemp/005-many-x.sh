f=$(mktemp -p . XXXXXXXXXXXX)
case "$f" in ./????????????) echo long;; *) echo "bad $f";; esac
f=$(mktemp -p . aXXXb.XXX)
case "$f" in ./aXXXb.???) echo last-run;; *) echo "bad $f";; esac
mktemp -p . XX 2>&1 | sed 's/XX.*/X/'
