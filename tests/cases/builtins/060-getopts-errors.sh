# getopts reports a bad option with the script name and no line number
f() { while getopts "ab:" o "$@"; do echo "o=$o"; done; }
f -x 2>&1 | sed 's/^.*\.sh: //'
f -b 2>&1 | sed 's/^.*\.sh: //'
