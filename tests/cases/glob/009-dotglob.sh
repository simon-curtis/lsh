# dotglob includes hidden files but never . or ..
mkdir d; touch d/.a d/b
echo d/*
shopt -s dotglob
echo d/*
