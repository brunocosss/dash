shopt -s extglob

helpTimer(){
    cat <<- EOF
    Usage: dash timer [OPTIONS]

    Options:
        help, -h                         Show this message
        [minutes]                        Start a timer.
        pomodoro                         Start a pomodoro timer. 25 minutes, 5 minutes break and a 20 minutes break after four intervals
EOF
}

customTimer(){
    echo "Started $1 minutes timer"
    SECONDS=0
    trap 'interruption $SECONDS' SIGINT
    while (( $SECONDS < $1*60 )); do
        local totalSeconds=$(( $1 * 60 - SECONDS))
        local minutesRemaining=$(( totalSeconds / 60 ))
        local secondsRemaining=$(( totalSeconds % 60))
        printf "\rTime left: %02i:%02i" "$minutesRemaining" "$secondsRemaining" 2>/dev/null
    done
    ffplay -nodisp -loglevel quiet -autoexit "$PROGRAM_DIR/resources/alarm.mp3"
    echo "Finished timer"
}

pomodoro(){
    for i in {1..4}; do
        echo "Cycle $i started"
        customTimer 25
        if (( i != 4)); then
            echo "Break $i started"
            customTimer 5
        fi
    done
    echo "Finished! Take 20 minutes off and start a new cycle"
}


timer(){
    case "$1" in
    pomodoro)
        pomodoro
        ;;
    +([0-9]))
        customTimer "$@"
        ;;
    *)
        helpTimer
        ;;
    esac
}