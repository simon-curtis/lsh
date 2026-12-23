echo 'echo "sourced ${BASH_ARGC[@]}|${BASH_ARGV[@]}"' > src
shopt -s extdebug
f() { echo "${BASH_ARGC[@]}|${BASH_ARGV[@]}"; shift; echo "${BASH_ARGC[@]}|${BASH_ARGV[@]}"; }
g() { f x; }
f a 'b c'; g y z; (f 1)
. ./src; . ./src q w
shopt -u extdebug
echo "${BASH_ARGC[@]}|${BASH_ARGV[@]}"
