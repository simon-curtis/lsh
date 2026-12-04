# the last definition wins and functions can define functions
f() { echo one; }
f() { echo two; }
f
make() { gen() { echo "generated $1"; }; }
type -t gen || echo not-yet
make
gen x
