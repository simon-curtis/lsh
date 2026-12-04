printf 'hello\n' > a
printf '' > empty
md5sum a empty
printf 'hello\n' | md5sum
sha1sum a
sha256sum a empty
sha512sum a
sha224sum a
sha384sum a
md5sum nofile
echo "rc=$?"
