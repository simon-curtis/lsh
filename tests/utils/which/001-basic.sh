mkdir bin1 bin2
printf '#!/bin/sh\n' > bin1/tool
printf '#!/bin/sh\n' > bin2/tool
printf '#!/bin/sh\n' > bin1/plain
chmod +x bin1/tool bin2/tool
W=$(command -v which)
PATH=$PWD/bin1:$PWD/bin2 $W tool | sed "s|^$PWD|PWD|"
PATH=$PWD/bin1:$PWD/bin2 $W -a tool | sed "s|$PWD|PWD|"
PATH=$PWD/bin1 $W plain
echo "rc=$?"
PATH=$PWD/bin1 $W nosuch tool | sed "s|$PWD|PWD|"
echo "rc=${PIPESTATUS[0]}"
which ./bin1/tool | sed "s|$PWD|PWD|"
