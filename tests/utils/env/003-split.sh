env -i -S 'A=1 B=2' 2>&1
env -S 'printf %s\n a b'
env -i A=1 env
env -u NOPE -i K=v
env -i 'A=has space' printenv A
