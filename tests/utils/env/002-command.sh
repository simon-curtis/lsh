env true
echo "rc=$?"
env false
echo "rc=$?"
env nosuchcommand
echo "rc=$?"
env -0 -i A=1 B=2 | od -c
mkdir sub
env -C sub pwd | sed "s|^$PWD|PWD|"
env -- -i 2>/dev/null
echo "rc=$?"
