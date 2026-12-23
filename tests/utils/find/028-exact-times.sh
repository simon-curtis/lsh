export TZ=UTC LC_ALL=C
touch -d @1000000000.25 a
touch -d @1000000000.5 b
touch -d @1000000000.75 c
find . -type f -newer b
find . -type f ! -newer b | sort
find a -printf '%T@ %T+ %TS %TT %TX %TY\n%A@ %t\n%a\n'
