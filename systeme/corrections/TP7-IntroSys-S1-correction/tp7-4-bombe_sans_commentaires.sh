#!/bin/bash
effaceEtRenvoieTailleChaine() {
    tailleChaine=$1
    txt=$2
    let "nbCaracSup = tailleChaine - ${#txt}"
    if [ ${nbCaracSup} -gt 0 ]
    then
        for i in $(seq 1 ${nbCaracSup})
        do
            echo -n " "
        done
    fi
    return ${#txt}
}
bombe() {
    temps=`date +%s`
    chrono=10
    tailleLigne=0
    if [ $# -ge 1 ] && [ -n $1 ]
    then
        [ $1 -eq 1 ] 2> /dev/null
        if [ $? -eq 0 -o $? -eq 1 ]
        then
            essaisMax=$1
        else
            echo -e "Utilisation :\n\t$0 [NbEssaisMax]"
            echo -e "Paramètre(s) :\n\tNbEssaisMax : Nombre d'essais maximum pour saisir le mot de passe.\n"
            exit 2
        fi
    else
        essaisMax=3
    fi
    while [ -z "${mdp}" -o "${mdp}" != "iut" ]
    do
        let "tempsrestant = chrono - ($(date +%s) - temps)"
        if [ ${tempsrestant} -gt 0 -a ${essaisMax} -gt 0 ]
        then
            txt="Temps restant avant explosion : $tempsrestant seconde"
            if [ ${tempsrestant} -gt 1 ]; then txt="${txt}s"; fi
            txt="${txt}. Mot de passe de désamorçage ($essaisMax essai"
            if [ ${essaisMax} -gt 1 ]; then txt="${txt}s"; fi
            txt="${txt} restant"
            if [ ${essaisMax} -gt 1 ]; then txt="${txt}s"; fi
            txt="${txt}) : "
            echo -n -e "\r${txt}"
            effaceEtRenvoieTailleChaine ${tailleLigne} "${txt}"
            tailleLigne=$?
            read -t ${tempsrestant} -s mdp
        else
            txt="BOOOM !"
            echo -e -n "\r${txt}"
            effaceEtRenvoieTailleChaine ${tailleLigne} "${txt}"
            tailleLigne=$?
            for i in {1..20}
            do
                echo -e -n "\a"
                sleep 0.15
            done
            echo 
            exit 1
        fi
        let "essaisMax = essaisMax - 1"
    done
    
    let "chrono = $(date +%s) - temps"
    txt="Bombe désamorcée en ${chrono} seconde"
    if [ ${chrono} -gt 1 ]; then txt="${txt}s"; fi
    txt="${txt}. Félicitation !"
    echo -e -n "\r${txt}"
    effaceEtRenvoieTailleChaine ${tailleLigne} "${txt}"
    echo 
    exit
}
clear
echo -n "Indiquer le nombre maximum d'essais pour désamorcer la bombe : "
read -s nbEssaisUtilisateur
bombe ${nbEssaisUtilisateur}
exit $?
