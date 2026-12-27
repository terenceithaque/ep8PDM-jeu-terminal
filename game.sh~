#!/bin/bash

# Charger les fichiers externes de fonctions
source ./modules/game_commands.sh
source ./modules/game_ls.sh
source ./modules/print_part.sh
source ./modules/script_commands.sh

test -d tmp || mkdir tmp # Le dossier tmp est temporaire, ne contenant qu'un fichier output.txt pour les commandes entrées
#./create_structure.sh

root_folder=$(pwd)
input_file="$root_folder/tmp/input.txt"
output_file="$root_folder/tmp/output.txt"


cat welcome.txt
game_ended=false
coffre_armoire_ouvert=false
command_history=() # Historique des commandes saisies par l'utilisateur

while (! $game_ended)
do

    current_location=$(pwd | sed "s|$root_folder|salle|g")
    # On demande à l'utilisateur une commande à exécuter
    read -e -r -p "($current_location)>" user_input
    command_history+=("$user_input")

    echo "Historique des commandes : ${command_history[@]}"
    declare -p command_history
    echo
    split_commands "$user_input" commands
    echo "Commandes séparées par des pipes : ${commands[@]}"
    executed_commands=0
    command_parameters=()
    command_output=""
    cat_output=false # Si true, affiche le contenu du fichier output.txt en fin de commande, sinon n'affiche rien
    
    for command in "${commands[@]}"; do
        echo "Commandes exécutées : $executed_commands"
        echo "Commande complète : $command"
        # On retrouve le nom de la commande et ses paramètres
        eval "command_arguments=($command)"
        command_name="${command_arguments[0]}"
        command_parameters=("${command_arguments[@]:1}")

       declare -p command_parameters
       echo "Paramètres de la commande : $command_parameters"
        
        next_command=$(get_next_command "$command" commands)
        echo "Commandes envoyées à get_next_command() : $commands"
        echo "Prochaine commande : $next_command"
        
        # Traitements à appliquer si la commande ls est saisie
        if [[ "$command_name" == "ls" ]]; then
            # Afficher les éléments en couleur selon le type de fichier
            current_folder=$(pwd)
            game_ls "$current_folder"
            
        # Traitements à appliquer si la commande cat est saisie
        elif [[ "$command_name" == "cat" ]]; then
            objet=${command_parameters[0]}
            if [[ $objet == "coffre" ]]; then
                cat_output=false
                if (! $coffre_armoire_ouvert); then
                    print_file_part 3 6 "coffre"
                    ligne_code_coffre=$(sed -n "6p" "coffre" | grep -E "^[^0-9]*([0-9][^0-9]*){1,4}$")
                    code_coffre=${ligne_code_coffre:16:20}
                    echo "Code extrait du coffre : $code_coffre"
                    if [[ "$code_coffre" == "0917" ]]; then
                        coffre_armoire_ouvert=true
                    fi

                else
                    print_file_part 9 10 "coffre"
                fi
            else
                cat_output=true
            fi
        fi

        echo
        # On exécute la commande avec les paramètres corrects
        if [[ "$command_name" != "cd" ]]; then 
            if (( executed_commands == 0 )); then
                # C'est la première commande exécutée, on n'utilise pas une sortie précédente
                "$command_name" "${command_parameters[@]}" > "$output_file" # On écrit la sortie de la commande dans output.txt

            else
                # Ce n'est pas la première commande exécutée, on utilise la sortie précédente
                "$command_name" "${command_parameters[@]}" \
                    < "$input_file" > "$output_file" # On utilise la sortie de la commande précedente comme entrée (input.txt) et on écrit la sortie de la nouvelle commande
                    # dans output.txt
           fi

           if [[ "$command_name" == "ls" ]]; then
                cat_output=false
           else
                cat_output=true

           fi

           if ( $cat_output ); then
                cat "$output_file"
           fi
           
           mv "$output_file" "$input_file" # On enregistre la sortie actuelle pour la prochaine commande
           
       else
            cat_output=false
            # Si la commande est cd, on l'exécute sans enregistrer de sortie
            cd -- "${command_parameters[@]}"
            > "$input_file" # On vide le fichier input.txt s'il existe, et on le crée vide sinon
            cat description # On affiche le contenu du fichier description
       fi 

       ((executed_commands++))
       done # Fin du parcours des commandes entrées
done # Fin du jeu

rm -r tmp
