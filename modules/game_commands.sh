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
    # On ne parcoure le tableau de commandes que s'il y a plus d'un élément
    if (( "${#received_commands[@]}" > 1 )); then
        echo "Le tableau contient plus d'une commande"
        for i in "${!received_commands[@]}"; do
            # On ne renvoie une valeur que si la liste a plus d'un élément
            if [[ "${received_commands[$i]}" == "$1" ]]; then
                next_i=$((i+1))
                echo "${received_commands[$next_i]}"
            else
                echo ""
            fi
        done
   else
    echo ""

  fi
}


# Renvoie 1 si le premier argument est dans le tableau de paramètres donné (deuxième argument)
is_argument_in() {
    # $1 est l'argument à rechercher, $2 le tableau d'arguments à parcourir
    local -n arg_to_find="$1"
    local -n arguments="$2"
    is_in=0
    for arg in "${argument[@]}"; do
        if [[ "$arg" == "$arg_to_find" ]]; then
            is_in=1
            break;

       fi
   done
   echo $is_in
}
