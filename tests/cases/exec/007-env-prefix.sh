# assignments before exec reach the program
export KEEP=k
ADDED=v exec env | grep -E '^(ADDED|KEEP)=' | sort
echo continues-because-pipeline
ADDED=w exec printenv ADDED KEEP
