# ERR is not inherited by functions without set -E
trap 'echo trapped' ERR
f() { false; true; }
f
echo ---
g() { return 1; }
g
echo ---
set -E
f
