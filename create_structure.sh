#!/bin/bash

## Ce script sert à créer la structure de fichiers interne au jeu

folder_structure=$(jq ".salle" game_structure.json)
folders=$(jq -r ".salle | keys[]" game_structure.json)
declare -p folders

for folder in $folders; do
    test -d "$folder" || mkdir "$folder"
    folder_content=$(jq -r --arg final_folder "$folder" ".salle[$final_folder]" game_structure.json)
    echo "Contenu du dossier $folder:"
    declare -p folder_content
done
