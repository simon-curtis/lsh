# pgrep runs inside the shell and never lists it
pgrep -c -p $$
echo "rc=$?"
