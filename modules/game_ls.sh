#!/bin/bash

hidden_files=($(ls | grep -E "\.sh\|.txt\|.md\|.git\|tmp\|modules\|description")) # Fichiers cachés par la commande ls implémentée dans le jeu
grep_options=()

# Exécute la commande ls en les fichiers internes du jeu à l'utilisateur
game_ls() {
    # $1 est le dossier dont le contenu doit être affiché
    ls --color "$1" | grep -F -v -f <(printf "%s " "${hidden_files[@]}")
}
