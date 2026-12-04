# --csv fields with quotes and newlines, FPAT, FIELDWIDTHS and typeof
printf 'a,"b,c",d\n"x ""q""",,z\n' > c.csv
awk --csv '{print NF; for (i = 1; i <= NF; i++) printf "[%s]", $i; print ""}' c.csv
awk -k '{print $2}' c.csv
printf 'a,"b\nc",d\n' | awk --csv '{print NR ": " $2}'
printf 'a,b\r\nc,d\r\n' | awk --csv '{print $2 "|"}'
awk --csv 'BEGIN{n = split("p,\"q,r\"", arr); print n, arr[2]}'
awk 'BEGIN{FPAT = "(\"[^\"]+\")|([^,]*)"} {print NF, $2}' c.csv | head -n 1
awk 'BEGIN{FPAT = "[^,]*"} {print NF; for (i = 1; i <= NF; i++) printf "[%s]", $i; print ""}' c.csv
printf 'a b,c\n' | awk 'BEGIN{FPAT = "[a-z]"} {print NF; FS = ","; $0 = $0; print NF}'
printf 'abcdefghij\n' | awk 'BEGIN{FIELDWIDTHS = "2 3 *"} {print NF, $1, $2, $3}'
printf 'abcdefghij\n' | awk 'BEGIN{FIELDWIDTHS = "2 1:3 2"} {print NF, $1, $2, $3; $1 = $1; print}'
printf 'abc\n' | awk 'BEGIN{FIELDWIDTHS = "2 5"} {print NF, $1, $2}'
echo 5 | awk 'BEGIN{x = 1; y = "a"; z[1]; print typeof(x), typeof(y), typeof(z), typeof(u), typeof(/re/)} {print typeof($1), typeof($1 ""), typeof($2)}'
