# tilde follows the current HOME
HOME=/nowhere
echo ~ ~/a
HOME=
echo "[$(echo ~)]"
