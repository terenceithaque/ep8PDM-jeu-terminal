#!/bin/bash

# Ce fichier implémente des fonctions courantes du jeu, notamment pour intervenir au niveau des commandes


# Sépare les commandes de l'entrée utilisateur fournie avec des pipes ("|")
split_commands(){
    IFS="|" read -ra commands <<< $1
    echo "${commands[@]}"
}
