#!/usr/bin/env bash

#Esto de abajo funciona solo en Linux, cambiar si quiero que funcione en MacOS
PROGRAM_DIR="$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")"
source "$PROGRAM_DIR/lib/task.sh"
source "$PROGRAM_DIR/lib/note.sh"
source "$PROGRAM_DIR/lib/timer.sh"
source "$PROGRAM_DIR/lib/utils.sh"

help() {
    cat <<- EOF
    Usage: dash [OPTIONS]

    Options:
       help, -h                  Show this message

       ${BOLD}TASKS${RESET}

       task list, list, -l                                    List all the tasks you have to do.
       task add, add, -a [-p high | med | low] "task"         Add a new task and assign a priority
       task done, done, -d <number(s)>                        Mark one or more tasks as completed and remove them from the list
       task clear                                             Delete all tasks
       task edit <number> "text"                              Edit the text of a task
       task history (clear)                                   Show (clear) the archive of tasks already completed

       ${BOLD}NOTES${RESET}

       note new "Title"                                       Create a new note and open the text editor on it
       note quick, quick "text"                               Create a quick short note without opening the text editor
       note list (quick)                                      Show a table with the title of all the notes you have, or the content of all the quick notes
       note view <number|name>                                Display the content of a note in the terminal
       note edit <number|name>                                Open a note in the text editor
       note search <keyword>                                  Search inside every note printing the title and the line where the keyword is said
       note rm (quick) <number|name>                          Remove a (quick) note

       ${BOLD}TIMER${RESET}

       timer [minutes]                                        Start a timer.
       timer pomodoro                                         Start a pomodoro timer. 25 minutes, 5 minutes break and a 20 minutes break after four intervals
EOF
}

subcommand="$1"
shift || true

case "$subcommand" in 
    task)
        task "$@"
        ;;
    note)
        note "$@"
        ;;
    timer)
        timer "$@"
        ;;
    list | -l)
        listTasks "$@"
        ;;
    add | -a)
        add "$@"
        ;;
    done | -d)
        mark_done "$@"
        ;;
    quick)
        quick "$@"
        ;;
    *)
        help
        ;;
esac