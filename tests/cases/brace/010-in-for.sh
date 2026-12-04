# a brace range drives a for loop
s=0
for i in {1..100}; do s=$((s+i)); done
echo $s
for f in file{1..3}.txt; do echo $f; done
