# range patterns, including one that starts and ends on the same record and one left open
printf 'a\nstart\nb\nend\nc\nstart\nd\n' > f
awk '/start/,/end/' f
awk '/start/,/end/ {print NR}' f
awk '/b/,/b/' f
awk 'NR==1,NR==2 {print "x" $0} /c/,/d/ {print "y" $0}' f
