#!/bin/bash

cat welcome.txt
game_ended=false

while (! $game_ended) 
do
    current_location=$(pwd)
    # On demande à l'utilisateur une commande à exécuter
    read -rp "($current_location)>" command
    # On retrouve le nom de la commande et ses paramètres
    read -r -a command_arguments <<< "$command"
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
done
