env -i 'A=x y' 'B=' 'C==' printenv A B C
env -i 'M=multi
line' printenv M
env -i A=1 printenv | wc -l
