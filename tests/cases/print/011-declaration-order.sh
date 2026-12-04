# declaration arguments print in the order written
f() { local a=1 b c=2; export x y=3 z; declare -a q=(1) r; }
declare -f f
