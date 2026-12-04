printf 'a' > 'sp ace'
printf 'b' > 'back\slash'
md5sum 'sp ace' 'back\slash'
md5sum -z 'sp ace' | od -c | head -2
md5sum - < 'sp ace'
