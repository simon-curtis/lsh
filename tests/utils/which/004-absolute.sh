mkdir bin
printf '#!/bin/sh\n' > bin/t
chmod +x bin/t
W=$(command -v which)
$W "$PWD/bin/t" | sed "s|$PWD|PWD|"
$W "$PWD/bin/none"
echo "rc=$?"
