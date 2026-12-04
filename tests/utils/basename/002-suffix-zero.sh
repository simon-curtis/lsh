basename -z a/b | od -c
basename -s .txt x.txt y.txt.txt
basename --suffix=.c --multiple a.c dir/b.c
basename -a -z p/q r/s | tr '\0' '\n'
