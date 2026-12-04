# a counting loop of arithmetic and tests, with no programs started
x=0
for ((i = 0; i < 200000; i++)); do
  if ((i % 3 == 0)); then
    x=$((x + i))
  fi
done
echo "$x"
