# return outside a function or sourced file fails and execution continues
return 3 2>/dev/null
echo "status=$?"
if true; then return 2>/dev/null; echo "in-if $?"; fi
echo end
