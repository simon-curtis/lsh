# ENVIRON, ARGV and ARGC, and changing ARGV in BEGIN
MYVAR=hello awk 'BEGIN{print ENVIRON["MYVAR"]}'
awk 'BEGIN{for (i = 0; i < ARGC; i++) print i, ARGV[i]}' one two three
printf 'from f\n' > f
printf 'from g\n' > g
awk 'BEGIN{ARGV[1] = "g"} {print}' f
awk 'BEGIN{ARGV[1] = ""} {print}' f g
awk 'BEGIN{ARGV[ARGC++] = "g"} {print}' f
awk 'BEGIN{ARGC = 2} {print}' f g
