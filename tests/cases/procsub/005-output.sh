# >( ) receives what is written to it
echo hello > >(tr a-z A-Z > out; touch done.flag)
while [ ! -e done.flag ]; do sleep 0.01; done
cat out
echo status=$?
