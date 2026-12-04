expr abc : 'b'
expr abc : '.*c$'
expr 'a.c' : 'a\.c'
expr aaa : 'a*'
expr abcabc : '\(abc\)*'
expr x : '\(x\)\{2\}'
echo "rc=$?"
