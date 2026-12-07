# a handoff runs its action in the shell with what the program wrote to the file the variable names
mkdir -p bin dest
printf '#!/bin/sh\necho "$HANDOFF_FILE" > seen.txt\necho "$FAKE_TARGET" > "$HANDOFF_FILE"\necho fakewt ran\nexit 3\n' > bin/fakewt
printf '#!/bin/sh\necho quiet ran\n' > bin/quiet
chmod +x bin/fakewt bin/quiet
export FAKE_TARGET="$PWD/dest"
export PATH="$PWD/bin:$PATH"
printf '%s\n' 'handoff fakewt HANDOFF_FILE cd' 'handoff quiet HANDOFF_FILE cd' 'handoff' 'fakewt; echo "status=$?"' 'pwd' 'echo "[${HANDOFF_FILE-unset}]"' 'test -e "$(cat seen.txt)" && echo left || echo removed' 'cd ~' 'quiet; echo "status=$?"; pwd' 'unhandoff fakewt' 'handoff' 'fakewt; echo "status=$?"; pwd' 'unhandoff fakewt 2>/dev/null; echo "status=$?"' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
