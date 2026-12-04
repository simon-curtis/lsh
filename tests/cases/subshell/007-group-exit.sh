# exit inside { } ends the script
echo a
{ echo b; exit 4; }
echo c
echo d
