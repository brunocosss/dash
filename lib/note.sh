NOTES_DIR="$PROGRAM_DIR/resources/notes"
quickNotes="$NOTES_DIR/quicks/quicks.txt"
EDITOR=nano

helpNotes() {
    cat <<- EOF
    Usage: dash note [OPTIONS]

    Options:
        help, -h                                         Show this message
        new "Title"                                      Create a new note and open the text editor on it
        quick, quick "text"                              Create a quick short note without opening the text editor
        list (quick)                                     Show a table with the title of all the notes you have, or the content of all the quick notes.
        view <number|name>                               Display the content of a note in the terminal
        edit <number|name>                               Open a note in the text editor
        search <keyword>                                 Search inside every note printing the title and the line where the keyword is said
        rm (quick) <number|name>                         Remove a (quick) note
EOF
}

new(){
    local -r dateTdy=$(date +%F)
    local -r name="${1// /-}"
    local notename=${dateTdy}_${name}
    echo "${BOLD} $1 ${RESET}" > "$NOTES_DIR"/"$notename".txt
    ${EDITOR} "$NOTES_DIR"/"$notename".txt
}

quick(){
    echo "$1" >> "$quickNotes"
}

listNotes(){
    if [[ $1 == 'quick' ]]; then
        if [[ -s "$quickNotes" ]]; then
            cat "$quickNotes" | nl -w 1 -s ". " "$quickNotes"
        else
            echo "Empty List"
        fi
    else
        mapfile -t notes < <(basename -a "$NOTES_DIR/"*.txt | sort)
        if [[ "${notes[0]}" != "*.txt" ]]; then
            local name_width=4
            local number_width=3
            local i=0
            for note in "${notes[@]}"; do
                ((i++))
                local name=${note#*_}
                if (( ${#name} > name_width )); then
                    name_width=${#name}
                fi
            done
            local i=0
            printf "| %-s | %-s | %-s | \n" "$(center Nr. "$number_width")" "$(center Name "$name_width")" "$(center Date 10)"
            for note in "${notes[@]}"; do
                ((i++))
                local date=${note%%_*}
                local name=${note#*_}
                printf "| %-s | %-s | %-s | \n" "$(center $i "$number_width")" "$(center "${name%.*}" "$name_width")" "$date"
            done
        else
            echo "Empty List"
        fi
    fi
}

view(){
    if (( $# == 1 )); then
        if [[ "$1" =~ ^[0-9]+$ ]]; then
            mapfile -t notes < <(basename -a "$NOTES_DIR/"*.txt | sort)
            cat "$NOTES_DIR/${notes[$1-1]}"
        else
            cat "$(find "$NOTES_DIR" -maxdepth 1 -type f -iname "*_${1}*")"
        fi
    else
        helpNotes
    fi
}

edit(){
    if (( $# == 1 )); then
        if [[ "$1" =~ ^[0-9]+$ ]]; then
            mapfile -t notes < <(basename -a "$NOTES_DIR/"*.txt | sort)
            nano "$NOTES_DIR/${notes[$1-1]}"
        else
            nano "$(find "$NOTES_DIR" -maxdepth 1 -type f -iname "*_${1}*")"
        fi
    else
        helpNotes
    fi
}

search(){
    if (( $# == 1 )); then
        mapfile -d '' -t matches < <(grep -lisZ "$1" "$NOTES_DIR"/*)
        for match in "${matches[@]}"; do
            local basename
            local name
            local line
            basename=$(basename "$match")
            name=${basename#*_}
            line=$(grep -i --color=always "$1" "$match")
            echo "${GREEN}$name  ->${RESET}   $line"
            echo
        done
    else
        helpNotes
    fi
}


remove(){
    if (( $# == 1 || $# == 2 )); then
        if [[ "$1" == "quick" ]]; then
            if [[ "$2" =~ ^[0-9]+$  ]]; then
                sed -i -e "${2}d" "$quickNotes"
            else
                helpNotes
            fi
        elif [[ "$1" =~ ^[0-9]+$  ]]; then
            mapfile -t notes < <(basename -a "$NOTES_DIR/"*.txt | sort)
            rm "$NOTES_DIR/${notes[$1-1]}"
        else
            rm "$(find "$NOTES_DIR" -maxdepth 1 -type f -iname "*_${1}*")"
        fi
    else
        helpNotes
    fi
}

note(){
    subcommand=$1
    shift || true
    
    case $subcommand in
    new)
        new "$@"
        ;;
    quick)
        quick "$@"
        ;;
    list)
        listNotes "$@"
        ;;
    view)
        view "$@"
        ;;
    edit)
        edit "$@"
        ;;
    search)
        search "$@"
        ;;
    rm)
        remove "$@"
        ;;
    *)
        helpNotes
        ;;
    esac
}