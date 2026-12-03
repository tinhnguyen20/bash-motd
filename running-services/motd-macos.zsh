# macOS greeting. Add this line to ~/.zshrc (adjust the path):
#   source /path/to/running-services/motd-macos.zsh

# A function keeps variables out of your interactive shell.
_motd_macos() {
    echo -e "\033[0;92m▄▄▄\033[0;37m \033[0;92m▄\033[0;32m \033[0;92m▄\033[0;37m \033[0;92m▄\033[0;37m \033[0;92m▄▄\033[0;32m \033[0;37m \033[0;92m▄▄\033[0m"
    echo -e "\033[0;32m▀■▄\033[0;37m \033[0;32m█▀█\033[0;37m \033[0;32m▄\033[0;37m \033[0;32m█■▄\033[0;37m \033[0;32m█■\033[0m"
    echo -e "\033[0;90m▀▀▀\033[0;37m \033[0;90m▀\033[0;32m \033[0;90m▀\033[0;37m \033[0;90m▀\033[0;37m \033[0;90m▀\033[0;32m \033[0;90m▀\033[0;37m \033[0;90m▀▀\033[0m"
    echo ""

    echo "=========================================="
    echo " SYSTEM POWER & SLEEP STATUS"
    echo "=========================================="
    pmset -g 2>/dev/null | awk '
        $1 == "SleepDisabled" || $1 == "sleep" || $1 == "displaysleep" ||
        $1 == "disksleep" || $1 == "hibernatemode" { printf " %-15s %s\n", $1, $2 }'

    echo ""
    echo "=========================================="
    echo " RUNNING DOCKER SERVICES"
    echo "=========================================="
    if ! command -v docker >/dev/null 2>&1; then
        echo " Docker is not installed or not in PATH."
    elif ! docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" 2>/dev/null; then
        echo " Docker is not running."
    fi
    echo "=========================================="
    echo ""
}
_motd_macos
unfunction _motd_macos
