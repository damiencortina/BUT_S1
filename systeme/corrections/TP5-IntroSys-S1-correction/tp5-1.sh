#/bin/bash

# TP 5, exercice 1

# On demande le nom directement avec le paramètre -p de read :
read -p "Quel est votre nom ? " nom
# Note : On aurait également pu mettre un echo avant le read, et ne pas utiliser le paramètre -p

# Idem pour le prénom (variante en mettant un echo avant le read.
# Seule différence : On a un saut de ligne entre le texte et la saisie) :
echo "Quel est votre prénom ?"
read prenom

# On affiche la phrase avec les variables en une seule fois avec echo :
echo "Bonjour $prenom ${nom}."
# Rappel : On peut lire une variable soit en la préfixant uniquement avec un $,
# soit en l'appelant avec ${} (cette seconde notation est toutefois FORTEMENT recommandée)
