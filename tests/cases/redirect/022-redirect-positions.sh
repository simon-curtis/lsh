# redirections may appear anywhere in a simple command
> f echo first
echo se > g cond
cat f g
x=1 > h
echo "$x"; [ -f h ] && echo h-made
>a>b echo last
wc -l < a | tr -d ' '; cat b
