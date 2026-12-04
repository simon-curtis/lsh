TZ=UTC date -d '@86400' '+%F %T'
date -u -d '1970-01-02T00:00:00Z' +%s
date -u -d '2000-01-01 00:00:00 UTC' +%s
date -u -d '2024-01-31 12:00' '+%Y%m%d %H%M'
TZ=UTC date -d @0 -Ihours
TZ=UTC date -d @0 -Iminutes
TZ=UTC date -d @0 --rfc-3339=date
TZ=UTC date -d @0 --rfc-email
