#!/bin/bash
prefix=$1
count=$2
delay=$3
repo_name=$4
mkdir -p "$repo_name"
for ((i=0; i<$count; i++)); do
    timestamp=$(date +"%Y-%m-%d-%H-%M-%S-%3N")
    filename="${prefix}_${timestamp}.txt"
    touch "$repo_name/$filename"
    sleep_time=$(echo "$delay / 1000" | bc -l)
    sleep $sleep_time
done

