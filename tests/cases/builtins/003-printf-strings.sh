# printf %s with width and precision
printf '[%s]\n' abc
printf '[%5s]\n' ab
printf '[%-5s]\n' ab
printf '[%.3s]\n' abcdef
printf '[%6.2s]\n' xyz
printf '[%-6.2s]|\n' xyz
printf '[%*s][%.*s]\n' 4 a 2 bcd
printf '[%*s]\n' -4 a
