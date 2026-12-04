f=$(mktemp)
test -f "$f" && echo file
case "$f" in /*/tmp.??????????) echo default-name;; *) echo "bad $f";; esac
rm -f "$f"
d=$(mktemp -d)
test -d "$d" && echo dir
rmdir "$d"
g=$(mktemp foo.XXXX)
test -f "$g" && echo local
case "$g" in foo.????) echo local-name;; esac
stat -c %a "$g"
h=$(mktemp -p . bar.XXXXXX.txt)
case "$h" in ./bar.??????.txt) echo suffix;; *) echo "bad $h";; esac
mktemp x.XX
echo "rc=$?"
k=$(mktemp -u)
test -e "$k" || echo dry
e=$(TMPDIR=$PWD mktemp)
case "$e" in "$PWD"/tmp.*) echo tmpdir;; esac
