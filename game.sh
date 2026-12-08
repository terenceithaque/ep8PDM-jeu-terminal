#!/bin/bash

cat welcome.txt
game_ended=false

while (! $game_ended) 
do
    current_location=$(pwd)
    # On demande à l'utilisateur une commande à exécuter
    read -p "($current_location)>" command
    $command

    # On retrouve le nom de la commande et ses paramètres
    command_name=${command% *}
    command_params=${command%* }
    command_params=$(echo $command_params | sed "s/$command_name//g")
    echo $command_name
    echo $command_params
 
done
