printf 'a:b:c\nd:e:f\nnodelim\n' > f
cut -d: -f2 f
cut -d: -f1,3 f
cut -d: -f2- f
cut -d: -f-2 f
cut -d: -s -f1 f
cut -d: -f3,1 f
cut -d : --complement -f2 f
cut -d: -f1,3 --output-delimiter=' | ' f
