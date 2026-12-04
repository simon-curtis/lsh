# the results of parameter operators are split when unquoted
x='path/to the/file name'
printf '<%s>\n' ${x##*/}
printf '<%s>\n' "${x##*/}"
printf '<%s>\n' ${x//\// }
