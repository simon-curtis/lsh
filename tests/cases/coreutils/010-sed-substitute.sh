# sed s with flags, groups and other delimiters
echo 'aaa bbb' | sed 's/a/x/'
echo 'aaa bbb' | sed 's/a/x/g'
echo 'k=v' | sed 's/\(.*\)=\(.*\)/\2=\1/'
echo 'k=v' | sed -E 's/(.*)=(.*)/\2 \1/'
echo '/a/b' | sed 's|/|:|g'
echo 'abc' | sed 's/b/[&]/'
echo 'a1b2' | sed -e 's/[0-9]//g' -e 's/a/A/'
