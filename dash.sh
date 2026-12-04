#!/usr/bin/env bash

#Esto de abajo funciona solo en Linux, cambiar si quiero que funcione en MacOS
PROGRAM_DIR="$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")"
source "$PROGRAM_DIR/lib/task.sh"
source "$PROGRAM_DIR/lib/utils.sh"

help() {
    cat <<- EOF
    Usage: dash [OPTIONS]

    Options:
       help, -h                  Show this message

       ${BOLD}TASKS${RESET}

       task list, list, -l                                    List all the tasks you have to do.
       task add, add, -a [-p high | med | low] <task>         Add a new task and assign a priority
       task done, done, -d <number(s)>                        Mark one or more tasks as completed and remove them from the list
       task clear                                             Delete all tasks
       task edit <number> "text"                              Edit the text of a task
       task history (clear)                                   Show (clear) the archive of tasks already completed
EOF
}

subcommand="$1"
shift || true

case "$subcommand" in 
    task)
        task "$@"
        ;;
    list | -l)
        list
        ;;
    add | -a)
        add "$@"
        ;;
    done | -d)
        mark_done "$@"
        ;;
    *)
        help
        ;;
esac