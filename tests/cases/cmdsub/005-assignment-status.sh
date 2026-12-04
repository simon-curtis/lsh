# an assignment takes the status of its substitution
x=$(false); echo $?
x=$(exit 7); echo $?
x=$(true); echo $?
x=$(exit 3) y=$(exit 4); echo $?
a=$(false) true; echo $?
if v=$(echo out; false); then echo yes; else echo "no $v"; fi
