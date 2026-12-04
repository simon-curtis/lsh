# a redirect target glob with one match is used
touch only.txt
echo content > on*.txt
cat only.txt
touch other.txt
{ echo x > o*.txt; } 2>/dev/null
echo $?
