# source a library of functions and call them
mkdir lib
cat > lib/strings.sh <<'EOF'
# guard against double loading
[[ -n ${_STRINGS_LOADED:-} ]] && return 0
_STRINGS_LOADED=1
load_count=$((load_count + 1))
repeat() { local i out=; for ((i=0; i<$2; i++)); do out+=$1; done; echo "$out"; }
join_by() { local IFS=$1; shift; echo "$*"; }
EOF
cat > lib/math.sh <<'EOF'
max() { local m=$1 x; for x; do ((x > m)) && m=$x; done; echo "$m"; }
min() { local m=$1 x; for x; do ((x < m)) && m=$x; done; echo "$m"; }
lib_args="$# ${1-none}"
return 4
echo "not reached"
EOF
load_count=0
source lib/strings.sh
. lib/strings.sh
echo "loads=$load_count"
repeat '=-' 5
join_by / usr local bin
. lib/math.sh alpha beta
echo "source status=$? args=$lib_args"
set -- keep these
. lib/math.sh
echo "args=$lib_args mine=$*"
max 3 9 2; min 3 9 2
. lib/absent.sh 2>/dev/null || echo "missing library $?"
for f in lib/*.sh; do
    name=$(basename "$f" .sh)
    echo "$name: $(grep -c '()' "$f") functions"
done
unset -f max
max 1 2 2>/dev/null; echo "after unset: $?"
