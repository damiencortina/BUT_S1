#!/bin/bash

##############################################################
# Documentation des codes d'erreur                           #
##############################################################
# 1 : Le répertoire home de l'utilisateur n'existe pas       #
# 2 : Pas les droits sur le répertoire home de l'utilisateur #
# 3 : L"utilisateur existe déjà                              #
# 4 : Cas de figure qui ne doit normalement pas arriver      #
##############################################################

# On efface l'écran pour partir sur un affichage "propre" :
clear

# Initialisation des variables
login=""
nom=""
groupe=""
pass=""
repHome="/utilisateurs"

# Par sécurité, on vérifie si le répertoire "/utilisateurs" existe. Si non, on affiche une erreur et on quitte le script avec un code de retour 1 (erreur)
if [ ! -e "${repHome}" ]
then
	echo "Erreur : Le répertoire ${repHome} n'existe pas. Impossible d'exécuter ce script."
	echo "Merci de créer d'abord ce répertoire."
	exit 1
fi

# Par sécurité, on vérifie si le répertoire "/utilisateurs" a les droits de lecture et d'exécution.
# Si non, on affiche une erreur et on quitte le script avec un code de retour 2 (autre erreur)
if [ ! -r "${repHome}" ] || [ ! -x "${repHome}" ]
then
        echo "Erreur : Le répertoire ${repHome} n'a pas le droit de lecture ou le droit d'exécution. Impossible d'exécuter ce script."
        echo "Merci de régler d'abord correctement le mode de ce répertoire."
        exit 2
fi


# On demande les informations nécessaires...
read -p "Login de l'utilisateur ? " login

# On vérifie déjà si l'utilisateur existe déjà ou non.
# Avec le paramètre -x pour éviter de sortir un groupe "tititoto" si on cherche "tito"
cut -d: -f1 /etc/passwd | grep -q -x "${login}"

if [ $? -eq 0 ]
	then
	# Si oui, on informe l'utilisateur et on lui demande s'il veut continuer.
	read -p "L'utilisateur ${login} existe déjà. Souhaitez-vous ajouter cet utilisateur à un groupe ? (\"o\" pour Oui, n'importe quelle autre touche pour non) " ajouterAUnGroupe
	if [ "${ajouterAUnGroupe}" != "o" -a "${ajouterAUnGroupe}" != "O" ]
	then
		clear
		echo "Création de l'utilisateur annulée"
		# Code de retour 3 (autre erreur que les codes 1 et 2) si création annulée
        exit 3
	fi
else
    # L'utilisateur n'existe pas, il faudra le créer. Pour s'en rappeler, on positionne la variable ajouterAUnGroupe à 1 (= faux)
    ajouterAUnGroupe=1
fi

# On demande le groupe utilisateur (nécessaire autant pour créer un nouvel utilisateur que pour ajouter un utilisateur existant à un groupe)...
read -p "Groupe de l'utilisateur ? " groupe

# On vérifie si le groupe existe. On recherche par ligne entière avec ^ et $ (équivalent du paramètre -x) après avoir récupéré
# la liste des groupes avec juste leurs noms, pour éviter de sortir un groupe "tititoto" si on cherche "tito"...)
cut -d: -f1 /etc/group | grep -q "^${groupe}$"

if [ $? -ne 0 ]
then
	# Si le groupe n'existe pas, on le crée...
	# -n permet de ne pas faire de retour à la ligne à la fin du echo (cf . man echo)
	echo -n "Création du groupe ${groupe}... "
	groupadd ${groupe}
	echo "fait !"
else
	echo "Le groupe ${groupe} existe déjà, il n'est pas nécessaire de le créer."
fi

# On regarde si on doit créer l'utilisateur ou seulement l'ajouter à un groupe...
# Si on doit ajouter un utilisateur existant à un groupe, la variable vaut "o" ou "O" (la réponse de l'utilisateur).
# Si on doit créer un nouvel utilisateur, la variable vaut 1. Toute autre valeur est une erreur.
if [ "${ajouterAUnGroupe}" == "o" -o "${ajouterAUnGroupe}" == "O" ]
then
    # On ajoute l'utilisateur au groupe
    adduser ${login} ${groupe}
    # Fin du script, code de retour 0 car il s'est correctement déroulé.
    exit 0
    
elif [ "${ajouterAUnGroupe}" -eq 1 ]
then
    # L"utilisateur n'existe pas, il faut le créer.
    
    # On demande le nom complet...
    read -p "Nom complet de l'utilisateur ? " nom
    
    # On masque la saisie pour le mot de passe...
    read -s -p "Mot de passe de l'utilisateur ? " pass
    
    # On vérifie si un répertoire du nom du login existe déjà ou non...
    if [ ! -e "${repHome}/${login}" ]
    then
    	# S'il n'existe pas, on crée le répertoire du même nom, car useradd ne le créera pas tout seul.
    	mkdir ${repHome}/${login}
    fi
    
    # On crée l'utilisateur en indiquant le chemin du répertoire contenant les "home" avec le paramètre -b
    echo "Création de l'utilisateur en cours..."
    useradd -b "${repHome}" -c "${nom}" -g ${groupe} -p $(mkpasswd ${pass}) ${login}
    # On pourrait envisager ici de traiter le code de retour de useradd pour savoir si l'utilisateur a bien été créé ;) 
    echo "Utilisateur créé !"

    # Variante possible : On crée l'utilisateur en indiquant le chemin du répertoire home de l'utilisateur spécifiquement avec le paramètre -d :
    # useradd -d "${repHome}/${login}" -c "$nom" -g $groupe -p $(mkpasswd $pass) $login
    
    # Le répertoire utilisateur a été créé par root. Le propriétaire du répertoire est donc incorrect. On le change pour le login nouvellement créé :
    chown -R ${login}:${groupe} "${repHome}/${login}"
    
    # Note : Plutôt que de créer le répertoire utilisateur à la main (ligne 105) et de changer manuellement son propriétaire (ligne 118),
    # on peut aussi ajouter le paramètre "-m" (ou "--create-home") à la commande useradd pour lui indiquer explicitement de créer le dossier utilisateur.
    
    # L"utilisateur a été créé, le script s'est déroulé correctement, code de retour = 0
    exit 0


else
    # Ce cas ne devrait pas se produire. On génère un code de retour différent (4, par exemple)
    exit 4
fi

