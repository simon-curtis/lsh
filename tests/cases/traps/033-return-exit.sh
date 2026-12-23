# exit in a function ends the shell with its status and without the RETURN trap.
f() { trap 'echo trap' RETURN; exit 3; }
(f)
echo $?
