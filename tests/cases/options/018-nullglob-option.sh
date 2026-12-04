# shopt -s nullglob affects command arguments
shopt -s nullglob
set -- *.zz
echo $#
for f in dir/*; do echo never; done
echo end
