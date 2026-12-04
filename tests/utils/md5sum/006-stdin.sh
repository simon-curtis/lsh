printf 'abc' | md5sum
printf 'abc' | md5sum -
printf 'abc' | sha1sum - | cut -c1-8
