# needs: file-modes
touch f
chmod 640 f
chmod g=u f
stat -c %a f
chmod o=g f
stat -c %a f
chmod u-w,o+x f
stat -c %a f
chmod =r f
stat -c %a f
chmod 'a+r,u+w' f
stat -c %a f
