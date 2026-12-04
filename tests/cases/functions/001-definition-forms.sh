# the definition forms
a() { echo a; }
function b { echo b; }
function c() { echo c; }
d()
{
  echo d
}
e() ( echo e )
f() if true; then echo f; fi
my-func.x() { echo dashed; }
a; b; c; d; e; f; my-func.x
