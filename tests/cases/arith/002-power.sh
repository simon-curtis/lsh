# ** is right associative and binds tighter than *
echo $((2**10)) $((2**3**2)) $((3*2**2)) $((-2**2)) $((5**0))
( echo $((2**-1)) ) 2>/dev/null
echo status=$?
echo $((2**62))
