# a transaction processor with validation
declare -A bal=([ann]=100 [bob]=50)
transfer() {
  local from=$1 to=$2 amt=$3
  [[ -n ${bal[$from]+x} && -n ${bal[$to]+x} ]] || return 2
  (( amt > 0 && bal[$from] >= amt )) || return 1
  (( bal[$from] -= amt, bal[$to] += amt ))
}
for t in 'ann bob 30' 'bob ann 500' 'ann zed 1' 'bob ann 80' 'ann bob -5'; do
  transfer $t; echo "$t -> $?"
done
echo "ann=${bal[ann]} bob=${bal[bob]}"
