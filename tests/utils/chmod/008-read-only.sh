touch f
chmod 444 f
stat -c %a f
chmod 0644 f
stat -c %a f
chmod a-w f
stat -c %a f
chmod u+w f
stat -c %a f
chmod a=r f
stat -c %a f
chmod 'a+r,u+w' f
stat -c '%a %A' f
chmod -w f
stat -c '%a %A' f
chmod 999 f
echo "rc=$?"
chmod 644 nofile
echo "rc=$?"
