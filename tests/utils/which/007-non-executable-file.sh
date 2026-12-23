# needs: file-modes
mkdir -p b1/dir b2
printf '#!/bin/sh\n' > b1/plain
printf '#!/bin/sh\n' > b1/tool
printf '#!/bin/sh\n' > b2/tool
chmod -x b1/plain b1/tool
chmod +x b2/tool
W=$(command -v which)
PATH=$PWD/b1 $W plain
echo "rc=$?"
PATH=$PWD/b1 $W dir plain 2>/dev/null
echo "rc=$?"
PATH=$PWD/b1:$PWD/b2 $W -a tool | sed "s|$PWD|PWD|"
