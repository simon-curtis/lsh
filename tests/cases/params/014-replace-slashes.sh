# slashes in the pattern and the replacement
p=a/b/c
echo "${p//\//-}"
echo "${p//"/"/.}"
echo "${p/b/x\/y}"
d=/
echo "${p//$d/ }"
r=x/y
echo "${p/b/$r}"
