# NR, FNR and FILENAME across several files, and BEGINFILE and ENDFILE
printf 'a\nb\n' > one
printf 'c\n' > two
awk '{print FILENAME, NR, FNR, $0}' one two
awk 'FNR==1{print "first of", FILENAME}' one two one
awk 'BEGINFILE{print "open", FILENAME} ENDFILE{print "close", FILENAME, FNR}' one two
echo x | awk '{print FILENAME "|" NR}'
echo x | awk '{print FILENAME}' -
awk 'NR==FNR{seen[$1]; next} $1 in seen{print "both:", $1}' one one
