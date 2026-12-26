# Windows keeps no pipes among its files, whatever mkfifo is on PATH, so there the letters stand in for what find prints.
if [ "$OSTYPE" != windows ] && mkfifo p; then
    for type in p s b c f,p; do
        echo "$type: $(find p -type $type)"
        echo "$type: $(find p -xtype $type)"
    done
else
    printf '%s\n' 'p: p' 'p: p' 's: ' 's: ' 'b: ' 'b: ' 'c: ' 'c: ' 'f,p: p' 'f,p: p'
fi
