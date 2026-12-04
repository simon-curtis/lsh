# tee into a >( )
printf 'x\ny\n' | tee >(wc -l | tr -d ' ' > count; touch ok) >/dev/null
while [ ! -e ok ]; do sleep 0.01; done
cat count
echo status=$?
