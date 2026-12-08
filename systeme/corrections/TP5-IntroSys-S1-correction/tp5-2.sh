#!/bin/bash

# TP 5, exercice 2

# On demande le login :
read -p "Saisissez un login : " login

# On informe l'utilisateur que si le login s'affiche, c'est qu'il existe...
echo "Si le login que vous avez saisi est à nouveau affiché, alors il existe dans le système :"

# Et on recherche le login concerné en utilisant le fichier passwd, cut et grep :
cut -d: -f1 /etc/passwd | grep -x ${login}
# Note : Il faut bien commencer par le cut, pour n'avoir que la liste des logins
# sans autre information parasite, et ensuite seulement, faire le grep !

# Autre possibilité :
cut -d: -f1 /etc/passwd | grep ^${login}$

# Rappel : Ici, le second $ sert à délimiter la fin de la ligne,
# _tout comme le ^ indique le début de la ligne !
