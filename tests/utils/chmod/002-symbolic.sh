# needs: file-modes
touch f
chmod 644 f
chmod u+x f
stat -c %a f
chmod g+w,o-r f
stat -c %a f
chmod a=r f
stat -c %a f
chmod -w f
stat -c %a f
chmod +x f
stat -c %a f
chmod go= f
stat -c %a f
chmod u=rw,g=u f
stat -c %a f
