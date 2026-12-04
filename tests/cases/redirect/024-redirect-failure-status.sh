# an unopenable target gives status 1
mkdir d
{ echo x > d; } 2>/dev/null; echo $?
{ echo x > no/such/dir; } 2>/dev/null; echo $?
echo y > d/ok; cat d/ok
cat 2>/dev/null < nothere || echo fallback
