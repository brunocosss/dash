# shellcheck disable=SC2034

BOLD=$'\033[1m'
GREEN=$'\033[32m'
YELLOW=$'\033[33m'
RED=$'\033[31m'
RESET=$'\033[0m'

center(){
    local text=$1
    local width=$2
    local padding=$((width-${#text}))
    local left=$((padding/2))
    local right=$((padding-left))

    printf '%*s%s%*s' "$left" "" "$text" "$right" ""
}

interruption(){
    printf "\nTimer interrupted after %i seconds\n" "$1"
    exit 130
}