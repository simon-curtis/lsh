# exec redirections last for the rest of the script
exec 5>&1
exec > log
echo into-log
echo again
exec >&5 5>&-
echo back
cat log
