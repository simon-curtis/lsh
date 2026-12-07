# git SUB matches a handoff registered for git-SUB, as git runs that program for an unknown subcommand
mkdir -p bin dest
printf '#!/bin/sh\nsub="$1"\nshift\nexec "git-$sub" "$@"\n' > bin/git
printf '#!/bin/sh\necho "git-wt got $*"\necho "$FAKE_TARGET" > "$WT_FILE"\n' > bin/git-wt
chmod +x bin/git bin/git-wt
export FAKE_TARGET="$PWD/dest"
export PATH="$PWD/bin:$PATH"
printf '%s\n' 'handoff git-wt WT_FILE cd' 'git other 2>/dev/null; echo "status=$?"; pwd' 'git wt switch main; echo "status=$?"; pwd' 'cd ..' 'git-wt direct; pwd' | "$BASH" -i 2>/dev/null | sed "s|$PWD|.|g"
