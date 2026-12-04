# a pipeline inside a substitution
printf 'b\na\nc\na\n' > f
n=$(sort -u f | wc -l | tr -d ' ')
first=$(sort f | head -n 1)
echo "n=$n first=$first"
echo "joined=$(sort -u f | paste -sd, -)"
