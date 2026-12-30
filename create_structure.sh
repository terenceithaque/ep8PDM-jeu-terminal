#!/bin/bash

## Ce script sert à créer la structure de fichiers interne au jeu

folder_structure=$(jq ".salle" game_structure.json)
folders=$(jq -r '.salle | to_entries[] | select(.key != "type") | .key' game_structure.json)
declare -p folders

for folder in $folders; do
    test -d "$folder" || mkdir "$folder"
    while IFS= read -r element; do
        echo "Élémént : $element"
        parent_element=$(jq -r 'to_entries[] | .key' game_structure.json)
        cle=$(jq -r '.key' <<< "$element") # On récupère la valeur de la clé
        value=$(jq -c '.value' <<< "$element") # On récupère la valeur
        echo "Élémént parent : $parent_element"
        echo "Clé de l'élément : $cle"
        echo "Valeur : $value"

        if [[ "$cle" == "type" ]]; then
            if [[ "$value" == '"folder"' ]]; then
                echo "Chemin du dossier : $parent_element/$folder"
                mkdir "$parent_element/$folder"

            elif [[ "$value" == '"file"' ]]; then
                touch "$parent_element/$folder"
            fi
        elif [[ "$cle" == "content" ]]; then
            echo "La clé est content"
        fi
   done < <(jq -c --arg final_folder "$folder" '.salle[$final_folder] | to_entries[]' game_structure.json)


    echo
done
