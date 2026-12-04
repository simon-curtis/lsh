# fanning out background jobs and collecting results
mkdir results
work() { sleep 0.0$(( $1 % 3 )); echo $(( $1 * $1 )) > "results/$1"; [ $1 -ne 4 ]; }
declare -A pid
for i in 1 2 3 4 5; do work $i & pid[$i]=$!; done
for i in 1 2 3 4 5; do
  if wait ${pid[$i]}; then echo "$i ok $(< results/$i)"; else echo "$i failed $?"; fi
done
cat results/* | paste -sd+ -
