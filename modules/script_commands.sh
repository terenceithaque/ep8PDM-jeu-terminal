#!/bin/bash

# Renvoie 0 si la commande a une syntaxe de forme script (finit avec une extension .sh) ou 1 si ce n'est pas le cas
is_command_script(){
    # $1 est la commande dont on vérifie la forme
    if [[ $1 == *".sh"* ]]; then
        echo 0
    else
        echo 1
    fi
}
