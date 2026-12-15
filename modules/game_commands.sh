#!/bin/bash

# Ce fichier implémente des fonctions courantes du jeu, notamment pour intervenir au niveau des commandes


# Sépare les commandes de l'entrée utilisateur fournie avec des pipes ("|")
split_commands(){
    IFS="|" read -ra "$2" <<< "$1" # $1 est l'entrée utilisateur, $2 est un tableau
}


# Renvoie la commande suivant celle donnée en paramètre
get_next_command(){
    # $1 représente la commande actuelle, et $2 est un tableau de commandes
    local -n received_commands="$2"
    echo "Deuxième argument de gext_next_command() : $received_commands"
    for i in "${!received_commands[@]}"; do
        echo "Indice de la commande {$received_commands} : $i"i
        if [[ "$received_commands[$i]" == "$1" ]]; then
            next_i=$($i + 1)
            echo "$received_commands[$next_i]"
        fi
    done
}
