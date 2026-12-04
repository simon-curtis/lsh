mkdir b
printf '#!/bin/sh\n' > b/r
chmod +x b/r
W=$(command -v which)
PATH=$PWD/b:$PWD/b $W -a r | sed "s|$PWD|PWD|"
