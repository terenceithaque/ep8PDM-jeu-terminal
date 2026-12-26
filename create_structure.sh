#!/bin/bash

## Ce script sert à créer la structure de fichiers interne au jeu

# On crée les dossiers armoire, bureau, imprimante_3d
test -d armoire || mkdir armoire
test -d bureau || mkdir bureau
test -d imprimante_3d || mkdir imprimante_3d


# Crée la structure de fichiers à l'intérieur du dossier armoire
create_armoire_structure(){
    welcome_file_text=$(cat << EOM
        Bonjour et bienvenue dans ce jeu de résolution d'énigme.

        Vous vous réveillez dans une salle obscure. Vous vous sentez seul et surtout en insécurité. Vous sortez un briquet, ce qui vous permet toutefois d'y voir un peu plus clair.
        ENTREZ ls POUR VOIR LES OBJETS QUI VOUS ENTOURENT. 
        EOM
    )

}

exit
