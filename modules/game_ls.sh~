#!/bin/bash

hidden_files=$(ls | grep ".sh\|.txt\|.git\|tmp\|modules") # Fichiers cachés par la commande ls implémentée dans le jeu

# Exécute la commande ls en les fichiers internes du jeu à l'utilisateur
game_ls() {
    # $1 est le dossier dont le contenu doit être affiché
    (ls --color $1 | grep -v hidden_files)
}
