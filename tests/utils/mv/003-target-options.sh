mkdir d e
touch f g
mv -t d f g
ls d
mv -T d e
echo "rc=$?"
rmdir e 2>/dev/null
mv -T d e
ls e
touch h
mv -v h e
