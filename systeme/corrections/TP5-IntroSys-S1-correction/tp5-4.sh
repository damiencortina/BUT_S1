#!/bin/bash

# TP 5, exercice 4


# On demande à l'utilisateur d'indiquer le répertoire source :
read -p "Saisissez le chemin du fichier ou du répertoire à copier : " source

# On demande le répertoire de destination :
read -p "Saisissez le chemin de destination : " destination

# On crée le répertoire destination avec mkdir et le paramètre -p
# pour créer tous les répertoires manquants si nécessaire
mkdir -p ${destination}

# On lance alors la copie des fichiers :
cp -r ${source} ${destination}

# On informe l'utilisateur que la copie est terminée
echo "La copie est terminée."
