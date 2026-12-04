NOTES_DIR="$PROGRAM_DIR/resources/notes"
EDITOR=nano

helpNotes() {
    cat <<- EOF
    Usage: dash note [OPTIONS]

    Options:
        help, -h                                         Show this message
        new "Title"                                      Create a new note and open the text editor on it
        quick, quick "text"                              Create a quick short note without opening the text editor
        list                                             Show a table of all the notes you have highlighting quick notes.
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

note(){
    subcommand=$1
    shift || true
    
    case $subcommand in
    new)
        new "$@"
        ;;
    *)
        helpNotes
        ;;
    esac
}