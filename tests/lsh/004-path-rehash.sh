# path forgets the remembered program paths
mkdir -p one
printf '#!/bin/sh\necho from-one\n' > one/hello
chmod +x one/hello
printf '%s\n' 'hash -p /nowhere/hello hello' 'path one' 'hash -t hello 2>&1 | grep -c nowhere' 'hello' | "$BASH" -i 2>/dev/null
