export TZ=UTC
touch -d '2001-02-03 04:05:06.1234567Z' a
stat -c '%x|%y' a
stat -c '%Y|%.Y|%.0Y|%.3Y|%.12Y|%12.2Y|%-14.2Y|%016.3Y|%.7X' a
touch -d @-0.25 a
stat -c '%Y|%.2Y' a
