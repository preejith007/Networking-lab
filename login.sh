#!/bin/bash
read -p 'username:' user
read -sp 'password:' pass
echo
if [[ $user == "Admin" && $pass == "admin123" ]]; then
	echo -e "welcome! you are successfully logged in\n"
else
	echo -e "unsuccessfil login\n"
fi
