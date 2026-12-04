mkdir -p p/q
touch p/q/f
realpath p/q/f | sed "s|$PWD|PWD|"
realpath p//q///f | sed "s|$PWD|PWD|"
realpath . | sed "s|$PWD|PWD|"
realpath -L p/q/../q | sed "s|$PWD|PWD|"
