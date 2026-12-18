tasks="$PROGRAM_DIR/resources/tasks.txt"
archive="$PROGRAM_DIR/resources/archive.txt"

helpTask() {
    cat <<- EOF
    Usage: dash task [OPTIONS]

    Options:
        help, -h                                        Show this message
        list, -l                                        List all the tasks you have to do.
        add, -a [-p high | med | low] <task>            Add a new task and assign a priority
        done, -d <number(s)>                            Mark one or more tasks as completed and remove them from the list
        clear                                           Delete all tasks
        edit <number> "text"                            Edit the text of a task
        history (clear)                                 Show (clear) the archive of tasks already completed
EOF
}

listTasks() {
    if [[ $1 != "clear" ]]; then
        if [[ -f $tasks ]] ; then
            if [[ -s "$tasks" ]]; then
                cat "$tasks" | nl -w 1 -s ". " "$tasks"
            else
                echo "Empty list"
            fi
        else
            touch "$tasks"
            list
        fi
    else
        clear
    fi
}

add() {
    if [[ $# -eq 3 && $1 == '-p' ]]; then
        case $2 in
        low | l)
            echo "${GREEN}$3${RESET}" >> "$tasks"
            ;;
        med | medium | m)
            echo "${YELLOW}$3${RESET}" >> "$tasks"
            ;;
        high | h)
            echo "${RED}$3${RESET}" >> "$tasks"
            ;;
        esac
    elif [[ $# -eq 1 && $1 != '-p' ]]; then
        echo "$1" >> "$tasks"
    else
        helpTask
    fi
}

clear() {
    read -r -p "Are you sure you want to remove every task? [y/N] " response
    case $response in
        [yY][eE][sS]|[yY])
            : > "$tasks"
            echo "Tasks cleared"
            ;;
    esac
}

mark_done() {
    local sed_delete=""
    local sed_save=""
    for dones in "$@"; do
        sed_save+="${dones}p;"
        sed_delete+="${dones}d;"
    done
    sed -n "$sed_save" "$tasks" | awk ' NF { print $0, strftime("[%d-%m-%Y %H:%M:%S]"); next } { print }' >> "$archive"
    sed -i -e "$sed_delete" "$tasks"
}

edit() {
    sed -i "${1}s/.*/$2/" "$tasks"
}

history() {
    if [[ $1 == "clear" ]]; then
        : > "$archive"
        echo "History cleared"
    else
        if [[ -f $archive ]] ; then
            if [[ -s "$archive" ]]; then
                cat "$archive" | nl -w 1 -s ". " "$archive"
            else
                echo "You have no tasks in your archive"
            fi
        else
            touch "$tasks"
            list
        fi   
    fi
}

task() {
    subcommand="$1"
    shift || true

    case "$subcommand" in 
    list | -l)
        listTasks "$@"
        ;;
    add | -a)
        add "$@"
        ;;
    clear)
        clear
        ;;
    done | -d)
        mark_done "$@"
        ;;
    edit)
        edit "$@"
        ;;
    history | archive)
        history "$@"
        ;;
    *)
        helpTask
        ;;
esac
}