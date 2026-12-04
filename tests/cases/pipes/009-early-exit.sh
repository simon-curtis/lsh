# a reader that stops early ends the writer
seq 1 100000 | head -n 2
while :; do echo y; done | head -n 3
echo status=$?
echo "after $?"
