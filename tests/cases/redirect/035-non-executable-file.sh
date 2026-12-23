# needs: file-modes
# a file without the executable bit gives 126
echo 'echo hi' > plain
./plain 2>/dev/null; echo $?
chmod +x plain
./plain; echo $?
