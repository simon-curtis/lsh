# a syntax error stops before any assignment, an error while evaluating keeps those made
x=0; ( echo $(( x=5, 2+ )) ); echo "x=$x"
y=0; echo $(( y=5, 2+ )) 2>/dev/null; echo "y=$y"
z=0; (( z=7, 1/0 )) 2>/dev/null; echo "z=$z"
w=0; (( w++, w++, 3 3 )) 2>/dev/null; echo "w=$w"
v="1+"; (( q = v )) 2>/dev/null; echo "q=$q"
