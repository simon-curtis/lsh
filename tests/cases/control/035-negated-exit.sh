# ! leaves the status of exit and return alone.
(! exit 3)
echo $?
(! exit 0)
echo $?
f() { ! return 4; }
f
echo $?
g() { ! false; }
g
echo $?
for item in one two; do
    ! break
done
echo $? $item
