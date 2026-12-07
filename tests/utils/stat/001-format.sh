echo hi > f
: > e
mkdir d
touch -d @1000000000 f e
stat -c '%a|%A|%b|%B|%F|%n|%N|%o|%s|%X|%Y|%%' f e
stat -c '%a %n' d
stat -c '%F %y' f
stat --printf '%s\n%n\t\x41\101\n' f
stat -c '%04a|%#a|%-5s|%5s|%.3A|%05s|%Q' f
stat --format=%s f
stat -c %s nosuch f 2>&1
echo "rc=$?"
stat 2>&1
echo "rc=$?"
