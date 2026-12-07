#!/bin/bash

cat welcome.txt
game_ended=false

while (! $game_ended) 
do
    # On demande à l'utilisateur une commande à exécuter
    read -p ">" command
    $command

done
