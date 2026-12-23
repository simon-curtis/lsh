printf 'x\n' > a
ln a b
ln a c
printf 'x\n' > single
find . -type f -links 1
find . -type f -links +1 | sort
find . -type f -links -3
find . -type f -printf '%n %f\n' | sort
