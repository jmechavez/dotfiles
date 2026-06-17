# Starship prompt
set -x STARSHIP_CONFIG ~/.config/starship.toml
starship init fish | source

# =========================
# Welcome Message
# =========================
function fish_greeting
    echo ""
    echo "  🏯 Howl's Moving Castle"
    echo ""
    echo "  "(set_color b5451b)"$(whoami)"(set_color normal)" at "(set_color b87333)"$(hostname)"(set_color normal)
    echo "  "(set_color 5a7a4a)"$(date '+%A, %B %d %Y %I:%M %p')"(set_color normal)
    echo ""
    echo "  "(set_color 4a6fa5)"  Docker:"(set_color normal)" $(docker ps -q | wc -l) running"
    echo "  "(set_color b87333)"  Uptime:"(set_color normal)" $(uptime -p)"
    echo "  "(set_color 5a7a4a)"  Memory:"(set_color normal)" $(free -h | awk '/^Mem/ {print $3 "/" $2}')"
    echo ""
end

# Auto start tmux
if status is-interactive
    if not set -q TMUX
        tmux new-session -A -s main
    end
end

# Cursor color and blink
if set -q TMUX
    echo -ne '\ePtmux;\e\e[5 q\e\\'
    echo -ne '\ePtmux;\e\e]12;#b5451b\007\e\\'
else
    echo -ne '\e[5 q'
    echo -ne '\e]12;#b5451b\007'
end

# Zoxide
zoxide init fish | source

# FZF
fzf --fish | source

# Editor
set -x EDITOR nvim
set -x VISUAL nvim

# Path
fish_add_path ~/.local/bin
fish_add_path /usr/local/bin

# eza aliases
alias ls='eza --icons --group-directories-first'
alias ll='eza --icons --group-directories-first -l'
alias la='eza --icons --group-directories-first -la'
alias lt='eza --icons --group-directories-first --tree'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Nvim
alias v='nvim'
alias vi='nvim'
alias vim='nvim'

# Docker
alias dps='docker ps'
alias dpsa='docker ps -a'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcr='docker compose restart'
alias dcl='docker compose logs -f'

# Git
alias g='git'
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline'

# Yazi
alias y='yazi'

# System
alias update='sudo dnf upgrade'
alias install='sudo dnf install'
alias remove='sudo dnf remove'
alias search='sudo dnf search'

# Config shortcuts
alias cfg='cd ~/.config'
alias dotfiles='cd ~/dotfiles'
alias n8n='cd ~/docker/n8n'

# Clear screen
alias c='clear'
alias cls='clear'
