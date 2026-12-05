PATH=/usr/bin
hash; echo rc=$?
hash id stat; echo rc=$?
hash
id >/dev/null; id >/dev/null; stat . >/dev/null
hash
hash -t id; hash -t id stat; hash -t nosuch; echo rc=$?
hash -l
hash -p /bin/true tt; hash -t tt; tt; echo tt=$?
hash -d id; hash -d id; echo rc=$?
hash -r; hash; echo rc=$?
hash nosuch; echo rc=$?
hash -p /bin/true; echo rc=$?
