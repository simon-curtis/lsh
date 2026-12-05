uname -ms | sed 's/-[^ ]*//'
uname -mn | wc -w
uname -a | cut -d' ' -f1 | cut -d- -f1
uname --all | wc -w
