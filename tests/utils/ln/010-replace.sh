# a forced link never loses the file it names or the one it would replace
# needs: symlinks
echo data > file; echo old > taken; mkdir dir; echo kept > dir/file
ln -f file file 2> /dev/null; echo "$? $(cat file)"
ln -f ./file dir/../file 2> /dev/null; echo "$? $(cat file)"
ln -sf file file 2> /dev/null; echo "$? $(cat file)"
ln -s file link; ln -sf link file 2> /dev/null; echo "$? $(cat file)"
ln -f nothing taken 2> /dev/null; echo "$? $(cat taken)"
ln -f file taken; echo "$? $(cat taken)"
ln -f file taken; echo "$? $(cat taken)"
ln -sf file taken; echo "$? $(cat taken) $(readlink taken)"
ln -sf nothing taken; echo "$? $(readlink taken)"
ln -sf file dir; echo "$? $(readlink dir/file)"
ln -sfv file taken
ls -A . dir
