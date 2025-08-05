repo_name=$1
script_name="creation_script.sh"

mkdir -p root/$repo_name

find "$repo_name" -type f -name "*.txt" | while read file; do
    echo "Fichier trouvé : $file"

    filename=$(basename "$file")
    prefix=$(echo "$filename" | cut -d'_' -f1)
    datetime=$(echo "$filename" | cut -d'_' -f2 | sed 's/\.txt//')

    year=$(echo $datetime | cut -d'-' -f1)
    month=$(echo $datetime | cut -d'-' -f2)
    day=$(echo $datetime | cut -d'-' -f3)
    hour=$(echo $datetime | cut -d'-' -f4)
    minute=$(echo $datetime | cut -d'-' -f5)
    second=$(echo $datetime | cut -d'-' -f6)
    ms=$(echo $datetime | cut -d'-' -f7)

    newdir="root/$repo_name/$prefix/$year/$month/$day/$hour"
    mkdir -p "$newdir"

    newfile="${minute}${second}${ms}.dat"
    newpath="$newdir/$newfile"

    echo "$filename" > "$newpath"
    echo "$(realpath "$file")" >> "$newpath"
    echo "$script_name" >> "$newpath"

    chmod 600 "$newpath"
done

