# needs: file-modes
mkdir t
touch t/private t/program
chmod 600 t/private
chmod 755 t/program
find t -perm 600
find t -perm -u+x -type f
find t -perm /o+r -type f
