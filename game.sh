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
    command_name="${args[0]}"
    command_parameters=("${args[@]:1}")
    echo "Arguments de la commande : ${command_arguments}"
    echo "Nom de la commande : $command_name"
    echo "Paramètres de la commande : ${command_parameters}"

    $command
done
