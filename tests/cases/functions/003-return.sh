# return sets the status and stops the function
f() { return 3; echo no; }
f; echo $?
g() { false; return; }
g; echo $?
h() { (exit 7); }
h; echo $?
r() { return 256; }; r; echo $?
n() { return 257; }; n; echo $?
