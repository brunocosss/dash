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
    while (( $SECONDS < $1*60 )); do
        local totalSeconds=$(( $1 * 60 - SECONDS))
        local minutesRemaining=$(( totalSeconds / 60 ))
        local secondsRemaining=$(( totalSeconds % 60))
        printf "\rTime left: %02i:%02i" "$minutesRemaining" "$secondsRemaining"
    done
    ffplay -nodisp -loglevel quiet -autoexit "$PROGRAM_DIR/resources/alarm.mp3"
    echo "Finished timer"
}


timer(){
    case "$1" in
    pomodoro)
        shift || true
        echo xd
        ;;
    +([0-9]))
        customTimer "$@"
        ;;
    *)
        helpTimer
        ;;
    esac
}