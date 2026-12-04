echo 'abc-123 def' | tr -cd '[:alpha:]\n'
echo 'abc-123 def' | tr -c '[:alnum:]' _
echo 'a1b2' | tr -cs '[:digit:]' '\n'
