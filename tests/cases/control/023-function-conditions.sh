# a function call as an if or while condition
is_even() { (( $1 % 2 == 0 )); }
n=0
until ! is_even $n; do echo "even $n"; n=$((n+2)); [ $n -ge 6 ] && break; done
if is_even 3; then echo yes; else echo "no $?"; fi
