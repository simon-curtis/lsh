# a trap set in a function is global
setup() { local n=$1; trap "echo cleanup $n" EXIT; }
setup job1
echo working
echo still-working
