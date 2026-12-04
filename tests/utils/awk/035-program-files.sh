# programs from -f files, several -f options, -- and a program that reads its own operands
cat > prog.awk <<'AWK'
# count lines
{ n++ }
END { print "lines:", n }
AWK
printf 'function twice(x) { return 2 * x }\n' > lib.awk
printf 'BEGIN { print twice(21) }\n' > main.awk
printf 'a\nb\n' > f
awk -f prog.awk f
awk -f lib.awk -f main.awk
awk -- '{print "dash:", $0}' f
awk -f prog.awk -- f f
printf 'BEGIN {\n  x = 1 + \\\n      2\n  print x\n}\n' > cont.awk
awk -f cont.awk
