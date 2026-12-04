# extglob patterns in parameter operators and case
shopt -s extglob
x='   trim   '
x=${x##+( )}; x=${x%%+( )}
echo "[$x]"
n=000123; echo ${n##+(0)}
for v in y yes yess no; do
  case $v in y?(es)) echo "$v ok";; !(no)) echo "$v other";; *) echo "$v none";; esac
done
