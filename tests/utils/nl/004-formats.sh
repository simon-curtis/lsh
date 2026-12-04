seq 1 12 | nl -w2 -nrz
seq 1 3 | nl -s' : ' -w1
seq 1 3 | nl -i0
seq 1 3 | nl -v -1
seq 1 3 | nl --number-width=4 --number-format=ln
