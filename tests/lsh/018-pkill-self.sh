# pkill runs inside the shell and never signals it
pkill -0 -c -p $$
echo "rc=$?"
