# inside a function called as a condition set -e has no effect
set -e
f() { false; echo "continued in f"; return 1; }
if f; then echo yes; else echo no; fi
f || echo or-branch
f
echo not-reached
