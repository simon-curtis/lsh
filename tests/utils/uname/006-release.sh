uname -r | grep -c '^[0-9]'
uname -sr | cut -d' ' -f1 | cut -d- -f1
