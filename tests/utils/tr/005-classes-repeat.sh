echo 'Hello World 42' | tr '[:upper:][:digit:]' '[:lower:]*'
echo 'abcdef' | tr 'a-f' '[x*]'
echo 'abcdef' | tr 'a-f' 'x[y*2]z'
echo 'a  b' | tr '[:space:]' '[=_=]' 
echo 'abc' | tr '[=a=]' z
