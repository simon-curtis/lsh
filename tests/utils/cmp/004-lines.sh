printf 'one\ntwo\nthree\n' > a
printf 'one\ntwo\nthrex\n' > b
cmp a b
cmp --print-bytes a b
cmp --verbose a b
