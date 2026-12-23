# needs: file-modes
touch a b
chmod 600 a
chmod 644 b
chmod --reference=a b
stat -c %a b
chmod -c 600 b
chmod -c 640 b
chmod -f 644 nofile
echo "rc=$?"
