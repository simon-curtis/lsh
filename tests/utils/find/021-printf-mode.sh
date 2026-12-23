# needs: file-modes
mkdir t
touch t/x
chmod 640 t/x
find t -type f -printf '%m %M\n'
chmod 4751 t/x
find t -type f -printf '%m %M\n'
