touch a b
chmod 444 a
chmod 644 b
chmod --reference=a b
stat -c %a b
chmod -c 444 b
chmod -c 644 b
chmod -f 644 nofile
echo "rc=$?"
