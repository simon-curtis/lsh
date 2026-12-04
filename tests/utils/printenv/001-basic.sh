X=1 printenv X
printenv NOPE
echo "rc=$?"
A=1 B=2 printenv A B
A=1 printenv A NOPE
echo "rc=$?"
env -i Q=1 printenv
