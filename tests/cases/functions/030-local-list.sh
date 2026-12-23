# `local` and `local -p` list the locals of the running function only.
f() {
    local -p
    echo none
    local zeta=1 alpha
    local -i number=3
    local -a list=(1 2)
    local
    local -p
    local -p zeta
    local -p outside 2>&1 | sed 's/.*line [0-9]*: //'
    g
}
g() {
    local -p zeta 2>/dev/null || echo not here
    local mine
    local -p
    declare -p zeta
}
outside=1
f
h() { local -p; local given; local -p; }
given=2 h
