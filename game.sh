#!/bin/bash

root_folder=$(pwd)
echo "Dossier raciner : $root_folder"
cat welcome.txt
game_ended=false
coffre_armoire_ouvert=false

while (! $game_ended) 
do
    current_location=$(pwd | sed "s|$root_folder|root|g")
    # On demande à l'utilisateur une commande à exécuter
    read -rp "($current_location)>" command
    # On retrouve le nom de la commande et ses paramètres
    eval "command_arguments=($command)"
    echo $command_arguments
    command_name="${command_arguments[0]}"
    command_parameters=("${command_arguments[@]:1}")
    echo "Nom de la commande : $command_name"
    echo "Paramètres de la commande : ${command_parameters}"

    # Traitements à appliquer si la commande ls est saisie
    if [[ "$command_name" == "ls" ]]; then

        # Afficher les éléments en couleur selon le type de fichier
        if (! "--color" in "$command_parameters"); then
            command_parameters+=("--color") # Ajouter le paramètre --color s'il n'est pas présent
        fi
    fi

    # On exécute la commande avec les paramètres corrects
    "$command_name" "${command_parameters[@]}"

    if (! $coffre_armoire_ouvert); then
        code_coffre=$(cat coffre | grep "CODE DU COFFRE")
        echo "Code du coffre saisi : $code_coffre"
        if [[ "$code_coffre" == "0917" ]]; then
            $coffre_armoire_ouvert=true
        fi
    fi
done
