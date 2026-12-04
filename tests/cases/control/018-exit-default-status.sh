# exit without an argument uses the last status
echo start
(exit 6)
exit
echo not-reached
