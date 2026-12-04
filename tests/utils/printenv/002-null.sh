env -i A=1 B=2 printenv -0 | od -c
env -i A=x printenv -0 A | od -c
X= printenv X | od -c
