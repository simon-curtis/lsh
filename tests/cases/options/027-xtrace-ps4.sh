# set -x expands PS4, traces assignments and marks command substitution depth
exec 2>&1
PS4='+${LINENO}: '
set -x
a=1
b+=x
c=(1 2)
y=$(echo $(echo in))
A=3 true
set +x
