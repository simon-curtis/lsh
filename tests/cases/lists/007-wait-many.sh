# collecting several jobs by pid
pids=()
for n in 0 1 2; do
  (sleep 0.0$((3-n)); echo $n > out$n; exit $n) &
  pids+=($!)
done
fail=0
for p in "${pids[@]}"; do wait "$p" || fail=$((fail+1)); done
echo "failed=$fail"
cat out0 out1 out2
