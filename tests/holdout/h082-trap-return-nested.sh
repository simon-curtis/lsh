# cleanup stacks built from traps and arrays
declare -a cleanups=()
defer() { cleanups+=("$*"); }
run_cleanups() {
    local i
    for ((i=${#cleanups[@]}-1; i>=0; i--)); do
        eval "${cleanups[i]}"
    done
}
trap run_cleanups EXIT

mkdir -p scratch
defer 'echo "removed scratch"; rm -rf scratch'
echo data > scratch/one
defer 'echo "one had: $(cat scratch/one)"'
name='file with space'
echo more > "scratch/$name"
defer "echo 'closing $name'; rm 'scratch/$name'"
defer 'echo "left: $(ls scratch)"'

trap -p EXIT | grep -c run_cleanups
work() {
    trap 'echo "return from work"; trap - RETURN' RETURN
    echo working
}
work
work_quiet() { echo quiet; }
work_quiet
trap 'echo "debug off"' USR2
kill -s USR2 $BASHPID
trap - USR2
echo "end of script with ${#cleanups[@]} cleanups"
