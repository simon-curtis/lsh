printf 'abc\n' > f
md5sum --tag f
sha1sum --tag f
sha256sum --tag f > tagged
cat tagged
sha256sum -c tagged
printf 'x\n' | sha512sum --tag
