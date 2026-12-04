# loops, case and comments inside $()
x=$(for i in 1 2 3; do printf '%s,' $i; done)
echo ${x%,}
y=$(case abc in a*) echo starts-a;; *) echo other;; esac)
echo $y
z=$( # comment with )
  echo after-comment
)
echo $z
