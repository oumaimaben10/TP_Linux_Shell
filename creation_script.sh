#!/bin/bash
prefix=$1 # prefix des noms des fichiers 
count=$2 #prendre la deuxieme partie apres le prefix
delay=$3 #delais entre chaque fichier 
repo_name=$4 #ou stocker les fichiers 
mkdir -p "$repo_name" #creaton des dossiers (-p si jamais le dossier existe deja eviter les erreurs ) 
for ((i=0; i<$count; i++)); do #boucle qui va tourner , pour que chaque tour cree un fichier 
    timestamp=$(date +"%Y-%m-%d-%H-%M-%S-%3N") #time en millisecondes 
    filename="${prefix}_${timestamp}.txt" #assemble le nom du fichier 
    touch "$repo_name/$filename" #cree une fichier vide avec le nom defini 
    sleep_time=$(echo "$delay / 1000" | bc -l) #convertit le delai de la creation de deux fichiers 
    sleep $sleep_time
done


