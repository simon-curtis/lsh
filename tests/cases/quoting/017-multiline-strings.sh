# newlines survive inside quotes
msg="first
  second
third"
echo "$msg"
echo $msg
echo "$msg" | wc -l | tr -d ' '
exit 4
