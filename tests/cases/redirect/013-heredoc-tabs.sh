# <<- strips leading tabs from the body and the delimiter
if true; then
	cat <<-EOF
		indented with tabs
	  two spaces stay
	EOF
	cat <<-'Q'
	$literal
	Q
fi
