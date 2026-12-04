# "${1+"$@"}" passes arguments through unchanged
f() { echo "n=$#"; for a; do echo "<$a>"; done; }
g() { f ${1+"$@"}; }
g
g ''
g 'a b' c
