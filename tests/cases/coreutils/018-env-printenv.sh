# env sets and removes variables for one command
env X=1 Y=2 printenv X Y
export Z=3
env -u Z printenv Z; echo $?
printenv Z
env -i ONLY=1 "$(command -v env)"
