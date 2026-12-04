mkdir t
cd t
touch .hidden a.txt b.log c.txt
ls -1
ls -1a
ls -1A
ls -1 -I '*.txt'
ls -1 --hide='*.log'
ls -1 -d .
