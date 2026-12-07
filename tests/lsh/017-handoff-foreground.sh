# only a simple command in the foreground of the interactive shell hands off, and registering needs three arguments
mkdir -p bin dest
printf '#!/bin/sh\necho "$FAKE_TARGET" > "$HANDOFF_FILE"\necho fakewt ran\n' > bin/fakewt
chmod +x bin/fakewt
export FAKE_TARGET="$PWD/dest"
export PATH="$PWD/bin:$PATH"
printf '%s\n' 'handoff fakewt HANDOFF_FILE cd' 'handoff fakewt HANDOFF_FILE 2>/dev/null; echo "status=$?"' 'handoff fakewt 1bad cd 2>/dev/null; echo "status=$?"' 'fakewt | cat; pwd' '(fakewt); pwd' 'x=$(fakewt); pwd' 'fakewt & wait; pwd' 'command fakewt; pwd' 'fakewt; pwd' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
printf '%s\n' '"$BASH" -c "handoff a B cd 2>/dev/null; echo status=\$?"' 'handoff fakewt HANDOFF_FILE cd' '"$BASH" -c "fakewt; pwd"' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
