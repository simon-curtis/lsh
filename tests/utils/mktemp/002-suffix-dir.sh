d=$(mktemp -d -p .)
case "$d" in ./tmp.??????????) echo dir-name;; *) echo "bad $d";; esac
stat -c %a "$d"
f=$(mktemp --suffix=.log -p "$d")
case "$f" in "$d"/tmp.??????????.log) echo suffixed;; *) echo "bad $f";; esac
g=$(mktemp --tmpdir=. abc.XXXXX)
case "$g" in ./abc.?????) echo tmpdir-template;; *) echo "bad $g";; esac
mktemp -q -p nodir 2>&1
echo "rc=$?"
