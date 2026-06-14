printf "\n====== SCANNING FOR CREDIT CARD NUMBERS ======\n"
find . -type d -name ".git" -prune -o -type f -exec grep -E -H -n --color=always '(\b[0-9]{4}[- ]?){3}[0-9]{4}\b' {} +
echo "========= CREDIT CARD SCAN COMPLETE =========="

printf "\n==== SCANNING FOR SOCIAL SECURITY NUMBERS ====\n"
find . -type d -name ".git" -prune -o -type f -exec grep -E -H -n --color=always '\b[0-9]{3}-[0-9]{2}-[0-9]{4}\b' {} +
echo "======= SOCIAL SECURITY SCAN COMPLETE ========"

printf "\n========= SCANNING FOR PHONE NUMBERS =========\n"
find . -type d -name .git -prune -o -type f -exec grep -E -H -n --color=always '\b[0-9]{3}-[0-9]{3}-[0-9]{4}\b' {} +
find . -type d -name .git -prune -o -type f -exec grep -E -H -n --color=always '\([0-9]{3}\) [0-9]{3}-[0-9]{4}' {} +
echo "========= PHONE NUMBER SCAN COMPLETE ========="
