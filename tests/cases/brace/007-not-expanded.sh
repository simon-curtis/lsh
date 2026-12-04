# quoted and malformed braces stay literal
echo "{a,b}" '{1..3}' \{a,b}
echo {a} {} {a,b {1..} {..2} {1..a}
echo {a\,b}
x='{a,b}'; echo $x
y={a,b}; echo "$y"
