printf 'a' > 'sp ace'
md5sum 'sp ace'
md5sum -z 'sp ace' | od -c | head -2
md5sum - < 'sp ace'
