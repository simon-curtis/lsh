# two here-documents on one line and a pipe after the operator
cat <<A; cat <<B
first
A
second
B
cat <<C | tr a-z A-Z
piped
C
cat 3<<D <<E <&3
three
D
zero
E
