# changes inside a substitution do not escape
x=1; mkdir d
y=$(x=2; cd d; echo $x)
echo $x $y
[ -d d ] && echo still-above
z=$(exit 3; echo no); echo "[$z] $?"
