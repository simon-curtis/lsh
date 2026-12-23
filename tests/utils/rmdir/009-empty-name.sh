mkdir empty && cd empty
rmdir '' 2>&1
echo "rc=$?"
cd .. && ls
