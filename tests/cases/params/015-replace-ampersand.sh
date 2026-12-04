# patsub_replacement makes & stand for the matched text
x=abc
echo "${x/b/[&]}"
echo "${x/b/\&}"
echo "${x/b/"&"}"
shopt -u patsub_replacement
echo "${x/b/[&]}"
