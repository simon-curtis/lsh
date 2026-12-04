# conditions built from && and || lists
a=1 b=2
if [ $a = 1 ] && [ $b = 3 ] || [ $b = 2 ]; then echo yes; fi
if { false || true; } && ( exit 0 ); then echo grouped; fi
while read -r x && [ "$x" != stop ]; do echo "$x"; done <<'EOF'
go
on
stop
never
EOF
