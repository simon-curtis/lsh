# a callee sees and changes the caller's locals
inner() { echo "see $v"; v=changed; }
outer() { local v=local; inner; echo "now $v"; }
v=global
outer
inner
echo $v
