#!/bin/bash


# Ouvre le coffre (crée un dossier coffre à la place du fichier) si le code saisi dans le fichier est correct, sinon ne fait rien
ouvrir_coffre(){
    ligne_code_coffre=$(sed -n "4p" "coffre" | grep -E "^[^0-9]*([0-9][^0-9]*){1,4}$") # Ligne du fichier où le code est renseigné
    code_coffre=${ligne_code_coffre:16:20} # On récupère le code à 4 chiffres
    coffre_content=$(jq ".coffre" coffre_content.json | jq -r "keys[]")

    for file in $coffre_content; do
        file_content=$(jq -r ".coffre.$file" coffre_content.json)
    done


    # Si le code est faux : on affiche un message à l'utilisateur
    if [[ "$code_coffre" != "0917" ]]; then
        echo "Vous n'arrivez pas à ouvrir le coffre car le code est incorrect"

    else
        # On crée le dossier coffre_ouvert
        mkdir coffre_ouvert
        while IFS= read -r file; do
            file_name=$(jq -r '.key' <<< "$file")
            file_content=$(jq -r '.value' <<< "$file")

            echo "$file_content" > "coffre_ouvert/$file_name" # On écrit le fichier dans le dossier coffre_ouvert
        done < <(jq -c '.coffre | to_entries[]' coffre_content.json)

       echo "Vous avez réussi à ouvrir le coffre ! Déplacez-vous dans le dossier coffre_ouvert"

    fi

}

ouvrir_coffre
