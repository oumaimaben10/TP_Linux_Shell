#!/bin/bash

count=5
delay=200
repo_name="resultat"

devops=("linux" "git" "aws")
data=("python" "scala" "spark")
fonctionel=("spec" "sql" "postman")

run_creation() {
    local prefixes=("$@")
    for prefix in "${prefixes[@]}"; do
        echo "Lancement du script pour le préfixe : $prefix"
        ./creation_script.sh "$prefix" "$count" "$delay" "$repo_name"
    done
}

run_creation "${devops[@]}"
run_creation "${data[@]}"
run_creation "${fonctionel[@]}"

