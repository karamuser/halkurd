# ~/.bashrc - Halkurd

set -o ignoreeof

# Aliases
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias df='df -h'
alias free='free -h'
alias update='sudo apt update && sudo apt upgrade -y'
alias install='sudo apt install'
alias remove='sudo apt remove'
alias search='apt search'
alias fetch='halkurd-fetch'
alias h='halkurd-fetch'

# Prompt
PS1='\[\e[1;32m\]\u@halkurd\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ '

# عرض fetch مرة واحدة لكل مستخدم
if [ ! -f ~/.halkurd-fetched ]; then
    touch ~/.halkurd-fetched
    halkurd-fetch 2>/dev/null
fi

# History
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoreboth
shopt -s histappend

# === Halkurd fetch logos ===
alias neofetch='neofetch --ascii /usr/share/halkurd/h-logo.txt --ascii_colors 2 2'
alias fastfetch='fastfetch --logo /usr/share/halkurd/h-logo.txt --logo-color-1 green'

# Show Halkurd neofetch if installed
if command -v neofetch &> /dev/null; then
    neofetch --source /etc/skel/.config/neofetch/halkurd-logo.txt --colors 2 2 2 2 2 2
fi
