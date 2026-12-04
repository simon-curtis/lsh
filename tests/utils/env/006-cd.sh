mkdir -p d/e
env -C d/e pwd | sed "s|$PWD|PWD|"
env -C d sh -c 'ls'
