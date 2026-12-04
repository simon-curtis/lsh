# /# anchors at the start and /% at the end
x=abcabc
echo "${x/#abc/X}"
echo "${x/%abc/X}"
echo "${x/#bc/X}"
echo "${x/%ab/X}"
echo "${x/#/pre-}"
echo "${x/%/-post}"
