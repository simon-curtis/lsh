# { } runs in the current shell
x=1
{ x=2; }
echo $x
{ cd /; }
echo "$PWD"
{ false; true; false; }; echo $?
