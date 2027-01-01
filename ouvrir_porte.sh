#!/bin/bash

# On liste les fichiers contenant le mot "clef" dans leur nom et on les range dans un tableau
readarray -t clefs < <(ls | grep "clef")

# S'il n'y a aucune clef, afficher un message et s'arrêter ici
if (( ${#clefs[@]} == 0 )); then
    echo "Vous n'arrivez pas à ouvrir la porte car vous n'avez aucune clef sur vous"
    exit 1

else
    for clef in "${clefs[@]}"; do
        if [[ "$clef" == "clef_porte" ]]; then
            echo "Vous arrivez à ouvrir la porte avec la clef fabriquée par l'imprimante 3D. Félicitations !"
            exit 0
        fi
    done
    echo "La clef avec laquelle vous tentez d'ouvrir la porte n'est pas la bonne. Essayez-en une autre."
    exit 1
fi

