export TZ=UTC
for format in %N %3N %-N %_6N %-3N %012N %12N %_12N %1N %s.%N; do
    date -d @5.05 "+$format|"
    date -d @5 "+$format|"
done
date -d @-1.5 +%s.%N
date -d @1,25 +%s.%N
date -d '2001-01-01 00:00:01.1234567899' +%s.%N
date -d 2001-01-01T00:00:01.5Z +%s.%N
date -d '2001-01-01 00:00:01.5 UTC' -Ins
date -d @1. +%s
echo "rc=$?"
[ "$(date +%s%N)" -gt 1700000000000000000 ] && echo now
