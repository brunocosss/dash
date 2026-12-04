NOTES_DIR="$PROGRAM_DIR/resources/notes"
quickNotes="$NOTES_DIR/quicks.txt"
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
    *)
        helpNotes
        ;;
    esac
}