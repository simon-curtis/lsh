touch -d '2019-05-06 07:08:09' f
TZ=UTC date -r f '+%F %T'
date -r nofile
echo "rc=$?"
date -u -d @1700000000 -d @0 +%s
