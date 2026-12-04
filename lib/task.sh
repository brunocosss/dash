tasks="$PROGRAM_DIR/resources/tasks.txt"

helpTask() {
    cat <<- EOF
    Usage: dash task [OPTIONS]

    Options:
        help, -h                  Show this message
        list, -l                  List all the tasks you have to do.
        add, -a <task(s)>         Add new task(s)
        clear                     Delete all tasks
        done, -d <number(s)>      Mark one or more tasks as completed and remove them from the list
EOF
}

list() {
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
}

add() {
    for task in "$@"; do
        echo "$task" >> "$tasks"
    done
}

clear() {
    read -r -p "Are you sure you want to remove every task? [y/N] " response
    case $response in
        [yY][eE][sS]|[yY])
            : > "$tasks"
            ;;
    esac
}

mark_done() {
    local sed_expression=""
    for dones in "$@"; do
        sed_expression+="${dones}d;"
    done
    sed -i -e "$sed_expression" "$tasks"
}

task() {
    subcommand="$1"
    shift || true

    case "$subcommand" in 
    "")
        helpTask
        ;;
    list | -l)
        list
        ;;
    add | -a)
        add "$@"
        ;;
    clear)
        clear
        ;;
    help | -h)
        helpTask
        ;;
    done | -d)
        mark_done "$@"
        ;;
esac
}