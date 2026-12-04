# for loop over words, newlines in the header and variable after the loop
for x in a "b c" d
do
  echo "<$x>"
done
echo "after=$x"
for y in; do echo never; done; echo $?
for in in in; do echo $in; done
