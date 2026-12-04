mkdir t
cd t
touch b a c
touch -d @1000 a
touch -d @3000 b
touch -d @2000 c
printf '12345' > big
ls -1
ls -1r
ls -1t
ls -1S
ls -1U | sort
