#!/bin/bash

# TP 5, exercice 3


# On demande à l'utilisateur de saisir un mot-clef :
read -p "Saisissez un mot-clef : " motclef

# On demande le nom de fichier pour les résultats :
read -p "Saisissez un nom de fichier pour enregistrer les résultats : " fichier

# On actualise la liste des paquets en redirigeant la sortie standard vers /dev/null,
# ainsi que la sortie d'erreur vers la sortie standard, pour ne rien afficher :
apt update > /dev/null 2>&1

# On recherche les paquets disponibles correspondant au mot-clef, et on utilise
# la redirection de la sortie standard pour enregistrer le résultat dans le
# fichier spécifié :
apt-cache search ${motclef} > ${fichier}

# On informe l'utilisateur que la recherche est terminée
echo "La recherche des paquets concernant le mot-clef \"${motclef}\" a bien été effectuée et enregistrée dans le fichier \"${fichier}\"."



