date -d @0 '+%Y-%m-%d %H:%M:%S'
date -d @1700000000
date -u -d @1700000000 +%s
date -d @1700000000 '+%a %A %b %B %j %u %w %y %C %e %k %l %p %Z %z %:z'
date -d @1700000000 '+%D %F %T %R %r %h %n%t%%'
date -d @1700000000 '+%U %W %V %G %g'
date -d @1700000000 '+%-d %_m %^a %10A|%-H|%05Y'
date -d '2024-02-29 13:05' +%s
date -d '2024-02-29' '+%j %a'
date -d @1700000000 -R
date -d @1700000000 -I
date -d @1700000000 -Iseconds
date -d @1700000000 --rfc-3339=seconds
date -d @-86400 +%F
