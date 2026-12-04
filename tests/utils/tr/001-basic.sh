echo 'hello world' | tr a-z A-Z
echo 'hello world' | tr '[:lower:]' '[:upper:]'
echo 'hello' | tr el ip
echo 'abc' | tr abc x
echo 'abcabc' | tr -t abc xy
