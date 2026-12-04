# expansions nest inside operator words and patterns
file=report.txt; ext=.txt
echo "${file%$ext}.md"
echo "${file%"${file##*.}"}csv"
a=; b=; c=third
echo "${a:-${b:-$c}}"
echo "${a:-$(echo "${c^^}")}"
echo "${a:-$((1+2))}"
