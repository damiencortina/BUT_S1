#!/bin/bash

# TP 5, exercice 5


# On demande à l'utilisateur de saisir un login :
read -p "Saisissez un login : " login

# On demande le nom complet de l'utilisateur :
read -p "Saisissez le nom complet de l'utilisateur : " nom

# On demande le mot de passe de l'utilisateur sans l'afficher grâce à -s :
read -p "Saisissez le mot de passe de l'utilisateur : " -s pass

# On crée le compte utilisateur en utilisant useradd
# On crypte le mot de passe avec mkpasswd (cf. diapos 194/195)
# et on récupère la valeur grâce à $()
# On utilise le paramètre -c pour enregistrer le nom complet (cf. man useradd)
useradd -c "${nom}" -p $(mkpasswd ${pass}) ${login}
