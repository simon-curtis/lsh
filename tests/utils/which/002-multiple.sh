mkdir b1 b2
printf '#!/bin/sh\n' > b1/x
printf '#!/bin/sh\n' > b2/x
printf '#!/bin/sh\n' > b2/y
chmod +x b1/x b2/x b2/y
W=$(command -v which)
PATH=$PWD/b1:$PWD/b2 $W x y | sed "s|$PWD|PWD|"
PATH=$PWD/b1:$PWD/b2 $W -a x y | sed "s|$PWD|PWD|"
PATH=$PWD/b1:$PWD/b2 $W nope 2>/dev/null
echo "rc=$?"
PATH=:$PWD/b2 $W y | sed "s|$PWD|PWD|"
