expr abc : 'a\(.\)c'
expr abc : 'a.*'
expr abc : 'x'
echo "rc=$?"
expr abc : 'x\(.\)'
echo "rc=$?"
expr "hello world" : '.*o'
expr match foo 'f*'
expr abc : '.*\(b\)'
