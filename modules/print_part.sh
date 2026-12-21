#!/bin/bash


# Affiche des parties d'un fichier
print_file_part(){
    # $1 est la ligne de début d'affichage, $2 la ligne de fin d'affichage et $3 le fichier dont le contenu est affiché
    sed -n "$1,$2p" "$3"
}
