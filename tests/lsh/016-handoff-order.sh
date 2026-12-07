# several handoffs of a program run in registration order, and a failing action ends the rest and sets the status
mkdir -p bin dest dest2
printf '#!/bin/sh\necho "$FAKE_ONE" > "$ONE_FILE"\necho "$FAKE_TWO" > "$TWO_FILE"\n' > bin/multi
chmod +x bin/multi
export FAKE_ONE="$PWD/dest"
export FAKE_TWO="$PWD/dest2"
export PATH="$PWD/bin:$PATH"
printf '%s\n' 'handoff multi ONE_FILE cd' 'handoff multi TWO_FILE cd' 'multi; echo "status=$?"; pwd' 'cd ~' 'FAKE_ONE=nowhere multi 2>/dev/null; echo "status=$?"; pwd' 'handoff multi ONE_FILE echo one-is' 'cd ~' 'multi; echo "status=$?"; pwd' 'handoff' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
