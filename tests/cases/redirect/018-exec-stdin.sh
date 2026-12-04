# exec < changes the input of later commands
printf 'l1\nl2\nl3\n' > f
exec < f
read -r a
read -r b
echo "$b $a"
cat
