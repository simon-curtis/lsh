# run background jobs and gather their exit codes with wait
mkdir -p results
job() {
    local name=$1 rc=$2
    printf 'output of %s\n' "$name" > "results/$name.log"
    return "$rc"
}

declare -a pids names
i=0
for spec in lint:0 unit:2 docs:0 e2e:5; do
    name=${spec%:*}
    job "$name" "${spec#*:}" &
    pids[i]=$!
    names[i]=$name
    i=$((i+1))
done

failed=()
for idx in "${!pids[@]}"; do
    if wait "${pids[idx]}"; then
        echo "${names[idx]}: ok"
    else
        rc=$?
        echo "${names[idx]}: exit $rc"
        failed+=("${names[idx]}")
    fi
done

cat results/*.log
{ sleep 0.03; echo slow > order; } &
echo fast > early
wait
cat early order
( exit 9 ) &
wait $!
echo "waited status=$?"
echo "failed: ${failed[*]}"
exit ${#failed[@]}
