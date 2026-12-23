# needs: file-modes
touch f
chmod 600 f
stat -c %a f
chmod 755 f
stat -c %a f
chmod 0644 f
stat -c %a f
chmod 999 f
echo "rc=$?"
chmod 644 nofile
echo "rc=$?"
