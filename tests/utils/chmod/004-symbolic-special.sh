# needs: file-modes
touch f
chmod 644 f
chmod u+s f
stat -c %a f
chmod g+s f
stat -c %a f
chmod +t f
stat -c %a f
chmod a-st f
stat -c %a f
chmod 4755 f
stat -c '%a %A' f
chmod u-x f
stat -c '%A' f
