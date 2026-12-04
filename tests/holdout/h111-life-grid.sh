# a few generations of Conway's life on a small torus
W=6 H=6
rows=(
    ".#...."
    "..#..."
    "###..."
    "......"
    "......"
    "......"
)
cell() {
    local x=$(( ($1 + W) % W )) y=$(( ($2 + H) % H ))
    [[ ${rows[y]:x:1} == '#' ]]
}
step() {
    local x y dx dy n line next=()
    for ((y=0; y<H; y++)); do
        line=
        for ((x=0; x<W; x++)); do
            n=0
            for dx in -1 0 1; do
                for dy in -1 0 1; do
                    (( dx || dy )) || continue
                    cell $((x+dx)) $((y+dy)) && ((n++))
                done
            done
            if cell $x $y; then
                (( n == 2 || n == 3 )) && line+='#' || line+=.
            else
                (( n == 3 )) && line+='#' || line+=.
            fi
        done
        next+=("$line")
    done
    rows=("${next[@]}")
}
for gen in 1 2 3 4; do
    step
    echo "gen $gen"
    printf '%s\n' "${rows[@]}"
done
all=$(printf '%s' "${rows[@]}")
live=${all//./}
echo "live=${#live}"
