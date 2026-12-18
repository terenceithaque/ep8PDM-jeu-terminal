#!/bin/bash

# Charger les fichiers externes de fonctions
source ./modules/game_commands.sh
type get_next_command

mkdir tmp # Le dossier tmp est temporaire, ne contenant qu'un fichier output.txt pour les commandes entrées

root_folder=$(pwd)
echo "Dossier raciner : $root_folder"
output_file="$root_folder/tmp/output.txt"
echo "Fichier de sortie : $output_file"

cat welcome.txt
game_ended=false
coffre_armoire_ouvert=false

while (! $game_ended)
do
    current_location=$(pwd | sed "s|$root_folder|salle|g")
    # On demande à l'utilisateur une commande à exécuter
    read -rp "($current_location)>" user_input

    split_commands "$user_input" commands
    declare -p commands
    echo "Commandes séparées par des pipes : ${commands[@]}"
    echo "Nombre de commandes : ${#commands[@]}"
    echo "Première commande : ${commands[0]}"
    executed_commands=0
    command_parameters=()
    command_output=""
    
    for command in "${commands[@]}"; do
        echo "Commandes exécutées : $executed_commands"
        echo "Commande complète : $command"
        # On retrouve le nom de la commande et ses paramètres
        eval "command_arguments=($command)"
        command_name="${command_arguments[0]}"
        command_parameters=("${command_arguments[@]:1}")

        # Si une commande a déjà été exécutée avant, on ajoute sa sortie aux paramètres
        if (($executed_commands > 0)); then
            command_parameters+=("$command_output")
        fi

       declare -p command_parameters
       echo "Paramètres de la commande : $command_parameters"
        
        next_command=$(get_next_command "$command" commands)
        echo "Commandes envoyées à get_next_command() : $commands"
        echo "Prochaine commande : $next_command"
        
        # Traitements à appliquer si la commande ls est saisie
        if [[ "$command_name" == "ls" ]]; then

            # Afficher les éléments en couleur selon le type de fichier
            if (! "--color" in "$command_parameters"); then
                command_parameters+=("--color") # Ajouter le paramètre --color s'il n'est pas présent
            fi
        # Traitements à appliquer si la commande cat est saisie
        elif [[ "$command_name" == "cat" ]]; then
            objet=${command_parameters[0]}
            if [[ $objet == "coffre" ]]; then
                if (! $coffre_armoire_ouvert); then
                    command_name="head"
                    commands_parameters=("-n 6 coffre")

                else
                    command_name="tail"
                    command_parameters=("-n 1 coffre")
                fi
            fi
        fi

        # On exécute la commande avec les paramètres corrects
        if [[ "$command_name" != "cd" ]]; then 
            command_output=$("$command_name" "${command_parameters[@]}") # Sortie de la commande
            echo "Sortie de la commande $command : $command_output"
            echo $command_output > "$output_file"
            if (! $coffre_armoire_ouvert); then
                if [[ "$code_coffre" == "0917" ]]; then
                    $coffre_armoire_ouvert=true
                fi
            fi

        else
            "$command_name" "$command_parameters"
        fi
        ((executed_commands++))
        done
done

rm -r tmp
