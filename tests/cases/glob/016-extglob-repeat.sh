# extglob *() +() ?()
shopt -s extglob
touch f f1 f12 f123 fx
echo f*([0-9])
echo f+([0-9])
echo f?([0-9])
echo f?(1)2
