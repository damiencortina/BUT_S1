#!/bin/bash

# CODES
# 1 : La bombe a explosée

clear

time=$(date +%s)
chrono=60
essaisMax=3
let "essaisRestants = essaisMax"
while [ "${essaisRestants}" -gt 0 -a '(' -z "${password}" -o "$password" != "stop" ')' ]
do
	time2=$(date +%s)
	let "tempsRestant = chrono - (time2 - time)"
	echo -n -e "\rIl reste ${tempsRestant} seconde"
	if [ ${tempsRestant} -gt 1 ]
	then
		echo -n "s"
	fi
	echo -n ". Entrez le mdp (${essaisRestants} tentatives restantes) :"
	if [ ${tempsRestant} -lt 1 -o ${essaisRestants} -lt 0 ]
	then
		echo "BOOM"
		exit 1
	else
		let "essaisRestants -= 1"
		read -s -t ${tempsRestant}  password
	fi
done

echo "BRAVO"
exit 0
