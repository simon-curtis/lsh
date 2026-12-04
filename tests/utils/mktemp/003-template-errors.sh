mktemp abc 2>&1
echo "rc=$?"
mktemp a/b/c.XXXXXX 2>&1 | sed 's/XXXXXX.*/T/'
echo "rc=${PIPESTATUS[0]}"
f=$(TMPDIR=$PWD mktemp -t q.XXXXX)
case "$f" in "$PWD"/q.?????) echo t-flag;; *) echo "bad $f";; esac
