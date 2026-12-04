W=$(command -v which)
PATH= $W ls
echo "rc=$?"
mkdir b
printf '#!/bin/sh\n' > b/q
chmod +x b/q
cd b
PATH=. $W q | sed "s|$PWD|PWD|"
