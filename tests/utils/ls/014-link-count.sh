printf 'x\n' > a
ln a b
ln a c
printf 'x\n' > single
ls -l a single | while read mode links rest; do echo "$links"; done
stat -c '%n %h' a b single
rm b
stat -c '%n %h' a
