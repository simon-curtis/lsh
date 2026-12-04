# order build targets by their dependencies with a depth-first walk
declare -A deps state
cat > deps.txt <<'EOF'
app: core ui
ui: core theme
core: log
log:
theme:
tests: app mock
mock: core
EOF
while IFS=: read -r target needs; do
    deps[$target]=${needs# }
done < deps.txt

order=()
visit() {
    local t=$1 d
    case ${state[$t]-} in
        done) return 0 ;;
        busy) echo "cycle at $t"; return 1 ;;
    esac
    [[ -v deps[$t] ]] || { echo "no rule for $t"; return 2; }
    state[$t]=busy
    for d in ${deps[$t]}; do
        visit "$d" || return
    done
    state[$t]=done
    order+=("$t")
}

visit tests && echo "tests: ${order[*]}"
state=() order=()
declare -A state
visit ui; echo "ui($?): ${order[*]}"

deps[log]=app
unset state; declare -A state; order=()
visit app
echo "status=$?"
unset 'deps[theme]'
deps[log]=
unset state; declare -A state; order=()
visit app
echo "status=$? remaining=${#deps[@]}"
