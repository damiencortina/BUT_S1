#!/bin/bash

##########################################################
# Variante en deux fonctions, pour réutiliser une partie #
# plus importante du code.                               #
# Un des intérêts des fonctions est de ne pas avoir à    #
# écrire plusieurs fois la même portion de code.         #
# Dans cette variante, si on élimite les commentaires,   #
# le code est plus court que le premier corrigé.         #
##########################################################


########################################
# Documentation des codes d'erreur     #
########################################
# 1 : La bombe a explosé               #
# 2 : Erreur de syntaxe. Aide affichée #
########################################



# On efface l'écran
clear


##########################################################
# Déclaration de la fonction effaceEtRenvoieTailleChaine #
##########################################################

effaceEtRenvoieTailleChaine() {
    # Param 1 : taille de la chaîne de caractères précédente
    # Param 2 : nouvelle chaîne de caractères
    # On enregistre les paramètres dans des variables pour que ça soit plus parlant :
    tailleChaine=$1
    txt=$2
    
    # On calcule le nombre de caractères supplémentaires de la ligne affichée par rapport à la précédente (négatif si plus petite)
    # A noter que la variable tailleLigne correspond à la taille de la ligne du tour précédent, puisqu'on ne l'a pas encore actualisée !
    # C'est donc le nombre de caractères de la dernière ligne affichée, pas de la ligne en cours (et c'est justement ce qu'on cherche à avoir).
    let "nbCaracSup = tailleChaine - ${#txt}"
    if [ ${nbCaracSup} -gt 0 ]
    then
        # On écrit autant d'espace que nécessaire pour effacer le reste de la ligne.
        for i in $(seq 1 ${nbCaracSup})
        do
            echo -n " "
        done
    fi
    # Ensuite, on actualise la taille de la ligne écrite (sans les espaces supplémentaires) pour le echo suivant
    return ${#txt}
}


####################################
# Déclaration de la fonction bombe #
####################################

bombe() {
    # On définit l'heure actuelle en timestamp
    temps=`date +%s`
    # On définit la durée du compte à rebourd.
    chrono=10
    # On définit la taille de la dernière ligne écrite (Au départ : 0)
    tailleLigne=0
    
    # On définit le nombre d'essais maximum...
    # On commence par regarder si on a au moins un paramètre, et si celui-ci n'est pas vide
    if [ $# -ge 1 ] && [ -n $1 ]
    then
        # On vérifie si le paramètre est bien un entier. Pour cela :
        # On compare le paramètre à un entier, par exemple, 1. Si c'est un entier, la commande renverra 0 ou 1 (en fonction du résultat)
        # Sinon, la commande renverra 2 et affichera un message d'erreur.
        # On empêchera l'affichage de l'erreur en redirigeant la sortie d'erreur vers /dev/null.
        [ $1 -eq 1 ] 2> /dev/null
        # On récupère le résultat du test avec $? (valeur de retour de la dernière commande) et on vérifie si ça vaut 0 ou 1
        # On utilise la syntaxe -o pour le ou logique, car avec deux [ ], le premier [ ] modifierait la valeur de $?
        # On a aussi la possibilité d'enregistrer le code de retour dans une variable. Il est alors possible de la tester avec deux [ ]
        if [ $? -eq 0 -o $? -eq 1 ]
        then
            # Si on est bon, on enregistre la valeur dans la variable essaisMax.
            essaisMax=$1
        else
            # Sinon, on affiche la syntaxe à utiliser
            echo -e "Utilisation :\n\t$0 [NbEssaisMax]"
            echo -e "Paramètre(s) :\n\tNbEssaisMax : Nombre d'essais maximum pour saisir le mot de passe.\n"
            exit 2
        fi
    else
        # Si aucun paramètre, on définit le nombre d'essais maximum par défaut.
        essaisMax=3
    fi
    
    # Tant que le mot de passe est vide ou incorrect, on boucle
    while [ -z "${mdp}" -o "${mdp}" != "iut" ]
    do
        # On calcule le temps restant
        let "tempsrestant = chrono - ($(date +%s) - temps)"
        # Si on a encore du temps et qu'il reste des essais...
        if [ ${tempsrestant} -gt 0 -a ${essaisMax} -gt 0 ]
        then
            # On affiche la demande de mot de passe
            # On commence par créer une variable avec le texte à afficher.
            # Cela permettra de connaître ensuite la taille du texte à afficher,
            # pour pouvoir l'effacer correctement au echo suivant.
            txt="Temps restant avant explosion : $tempsrestant seconde"
            # On met un s à secondes si besoin...
            if [ ${tempsrestant} -gt 1 ]; then txt="${txt}s"; fi
            txt="${txt}. Mot de passe de désamorçage ($essaisMax essai"
            # On met un s si besoin à essai...
            if [ ${essaisMax} -gt 1 ]; then txt="${txt}s"; fi
            txt="${txt} restant"
            # On met un s si besoin à restant...
            if [ ${essaisMax} -gt 1 ]; then txt="${txt}s"; fi
            txt="${txt}) : "
            # On affiche la chaine générée...
            echo -n -e "\r${txt}"
            
            effaceEtRenvoieTailleChaine ${tailleLigne} "${txt}"
            tailleLigne=$?
            
            # Enfin, on demande concrètement la saisie de la variable, sans affichage supplémentaire.
            read -t ${tempsrestant} -s mdp
        else
            # Sinon, la bombe explose !
            txt="BOOOM !"
            echo -e -n "\r${txt}"
            
            effaceEtRenvoieTailleChaine ${tailleLigne} "${txt}"
            tailleLigne=$?
            
            # On bip un certain nombre de fois pour simuler l'explosion (le bip est déclenché par \a),
            # avec une pause entre chaque bip (sinon, les bips sont quasi "instantanés" et on n'en entend qu'un seul.)...
            for i in {1..20}
            do
                echo -e -n "\a"
                sleep 0.15
            done
            
            # Un saut de ligne pour finir pour que l'invite de commande se place sous la dernière phrase écrite.
            echo 
            exit 1
        fi

        # Fin de la boucle. Si la bombe n'a pas explosé, on est toujours là, donc on décrémente le nombre d'essais maximum
        let "essaisMax = essaisMax - 1"
    done
    
    # On est sorti de la boucle, donc la bombe a été désamorcée.
    # On calcule le temps écoulé depuis le début du script...
    let "chrono = $(date +%s) - temps"
    # Et on félicite le héros victorieux... sans faute d'orthographe ;)
    txt="Bombe désamorcée en ${chrono} seconde"
    # On ajoute un s si besoin (syntaxe réduite)
    if [ ${chrono} -gt 1 ]; then txt="${txt}s"; fi
    # Et on finit la phrase
    txt="${txt}. Félicitation !"
    
    echo -e -n "\r${txt}"
    
    effaceEtRenvoieTailleChaine ${tailleLigne} "${txt}"
    # Un saut de ligne pour finir pour que l'invite de commande se place sous la dernière phrase écrite.
    echo 
    exit
}

#######################
# Programme principal #
#######################

echo -n "Indiquer le nombre maximum d'essais pour désamorcer la bombe : "
# -s : Pour masquer la saisie, mais également empêcher le retour à la ligne ! ;) 
read -s nbEssaisUtilisateur
bombe ${nbEssaisUtilisateur}
# On quitte le script en renvoyant le code de retour de la fonction
exit $?
