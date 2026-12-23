# needs: special-names
printf 'a' > 'sp ace'
printf 'b' > 'back\slash'
md5sum 'sp ace' 'back\slash'
md5sum -z 'back\slash' | tr '\0' '\n'
