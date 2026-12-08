#!/bin/bash

####################################
# Documentation des codes d'erreur #
####################################
# 1 : La bombe a explosé           #
####################################


# On efface l'écran
clear
# On définit l'heure actuelle en timestamp
temps=$(date +%s)
# On définit la durée du compte à rebourd. Si spécifié en paramètre, on prend le paramètre, sinon, on définit une valeur par défaut
chrono=60

# Tant que le mot de passe est vide ou incorrect, on boucle
# On ne stocke pas le mot de passe dans une variable pour qu'il ne soit pas accessible en mémoire.
while [ -z "${mdp}" -o "${mdp}" != "iut-BM_90" ]
do
	# On calcule le temps restant
    # Note : Grâce à $(), on peut insérer directement le timestamp actuel, sans passer par une variable
	let "tempsrestant = chrono - ($(date +%s) - temps)"
	# Si on a encore du temps...
	if [ ${tempsrestant} -gt 0 ]
	then
		# On demande le mot de passe
		echo "Temps restant avant explosion : ${tempsrestant} seconde(s). Mot de passe de désamorçage : "
		# On demande le mot de passe, avec le timer calculé précédemment
        read -t ${tempsrestant} -s mdp
	else
		# Sinon, la bombe explose !
		echo "BOOOM !"
		# La bombe a epxlosé. Code de retour 1 !
        exit 1
	fi
done

echo "Bombe désamorcée. Félicitations !"
# Bombe désamorcée ! Code de retour 0 !
exit 0
