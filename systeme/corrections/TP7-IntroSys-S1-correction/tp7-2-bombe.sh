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
    let "tempsrestant = chrono - ($(date +%s) - temps)"
    # Si on a encore du temps...
    if [ ${tempsrestant} -gt 0 ]
    then
        # On demande le mot de passe
        # -n permet de ne pas créer de retour à la ligne à la fin du echo.
        # -e permet d'utiliser les codes échappés avec \
        # \r permet de revenir au début de la ligne.
        echo -n -e "\rTemps restant avant explosion : ${tempsrestant} seconde"
        # S'il reste plus d'une seconde, on ajoute le "s" pour l'accord...
        if [ ${tempsrestant} -gt 1 ]
        then
            echo -n "s"
        fi
        # et on affiche la fin de la phrase...
        echo -n ". Mot de passe de désamorçage : "
        # On demande le mot de passe, avec le timer calculé précédemment, et le -s pour ne pas afficher la saisie...
        read -t ${tempsrestant} -s mdp
    else
        # Sinon, la bombe explose !
        # \a permet de faire un bip dans le terminal
        echo -e "\rBOOOM !\a                                                                       "
        # La bombe a epxlosé. Code de retour 1 !
        exit 1
    fi
done

# On affiche la confirmation de désamorçage, avec suffisemment d'espaces pour effacer le texte précédemment affiché
echo -e "\rBombe désamorcée. Félicitations !                                                       "
# Bombe désamorcée ! Code de retour 0 !
exit 0
