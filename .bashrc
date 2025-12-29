# If not running interactively, don't do anything
[[ $- != *i* ]] && return

shopt -s histappend

PROMPT_COMMAND='history -a'
HISTCONTROL=ignoredups:erasedups
HISTSIZE=10000
HISTFILESIZE=20000
HISTTIMEFORMAT="%F %T "

export EDITOR="nvim"
export VISUAL="nvim"
# export EDITOR="emacs -nw"
# export VISUAL="emacs"
export PYTHON_HISTORY="$HOME/.cache/py_hist"
export GOPATH="$HOME/.cache/go"
export GNUPGHOME="$HOME/.local/share/gnupg"
export npm_config_cache="$HOME/.cache/npm"
export CARGO_HOME="$HOME/.cache/cargo"
export RUSTUP_HOME="$HOME/.local/opt/rustup"
export PROMPT_DIRTRIM=2
export QT_QPA_PLATFORMTHEME=qt6ct

PATH="$PATH:$HOME/.local/share/bin"

set "completion-ignore-case on"

y()
{
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

_custom_hypr()
{
    export XCURSOR_SIZE=24
    export SDL_VIDEODRIVER=wayland
    export _JAVA_AWT_WM_NONREPARENTING=1
    export XDG_CURRENT_DESKTOP=Hyprland
    export XDG_SESSION_DESKTOP=Hyprland
    export QT_QPA_PLATFORMTHEME=qt6ct
    export ELECTRON_OZONE_PLATFORM_HINT=wayland
    dbus-run-session Hyprland
    if [ -z $XDG_SESSION_ID ]; then
        return
    fi

    loginctl kill-session $XDG_SESSION_ID
}

eval "$(fzf --bash)"

bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

## Alias setup
# alias ls="ls -lASh --color=auto --group-directories-first --sort=time"
alias weather="curl wttr.in/surabaya"
alias touhou-playlist="mpv 'https://www.youtube.com/playlist?list=PLXZnhQ4xFkPXkPd0aiW3V12UMBFD38tXg' --no-video"
alias tarx="tar -xvzf"
alias grep="grep --color=always"
alias tm="tmux a || tmux"
alias rm="rm -I"
alias rsync="rsync -ah --info=progress2"
alias reloadmime="update-desktop-database ~/.local/share/applications/"
alias clean-orphan="sudo pacman -Qtdq | sudo pacman -Rns -"
alias clean-orphan-all="sudo pacman -Qttdq | sudo pacman -Rns -"
alias vim="nvim"

alias cddoc="cd /hdd/Documents"
alias cdpic="cd /hdd/Pictures"
alias cdvid="cd /hdd/Videos"
alias cdmus="cd /hdd/Music"

PS1='\u@\h:\w \$ '

export ANDROID_HOME=/opt/android-sdk
export ANDROID_SDK_ROOT=/opt/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export PATH=$PATH:$ANDROID_HOME/platform-tools
# source "/home/goad/Documents/dev/froullete-r/web/emsdk/emsdk_env.sh"
