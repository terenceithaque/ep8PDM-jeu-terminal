#!/bin/bash

# On liste les fichiers présents dans le dossier imprimante_3d et on les range dans un tableau
readarray -t fichiers < <(ls)

for fichier in "${fichiers[@]}"; do
    if [[ "$fichier" == "modele_clef" ]]; then
        echo "C'est la clef produite par l'imprimante 3D. Elle vous permettra d'ouvrir la porte de la salle." > clef_porte
        echo "L'imprimante 3D a reproduit le modèle que vous lui avez fourni avec succès. Utilisez ls pour voir ce qui a changé."
        exit
    fi
done

echo "Vous ne disposez pas du modèle de clef nécessaire à l'imprimante."
