# functions read stdin and write into pipes
upper() { tr a-z A-Z; }
emit() { echo one; echo two; }
emit | upper
emit > f; upper < f
x=$(emit | upper | tail -n 1); echo $x
