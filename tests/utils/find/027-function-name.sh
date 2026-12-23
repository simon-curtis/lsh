cat() { echo function; }
printf 'text\n' > file
find file -exec cat {} \;
find file -exec cat {} +
echo file | xargs cat
env cat file
cat
