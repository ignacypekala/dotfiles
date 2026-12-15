# Sourced by .bashrc but also .xsessionrc
export LANG=en_US.UTF-8
export EDITOR="nvim"

export MANWIDTH=80
export MANPAGER="nvim +Man!"

export FZF_DEFAULT_OPTS="--margin 5% --color bw,gutter:0,pointer:7,separator:0 \
--no-scrollbar --no-separator"
if fzf --version >/dev/null 2>&1; then
    eval "$(fzf --bash)"
fi

export CMAKE_EXPORT_COMPILE_COMMANDS=1

project_roots=(
    "$HOME"
    "$HOME/laby"
    "$HOME/laby/akso"
    "$HOME/laby/po"
)

extra_projects=(
)

add_path ~/.local/bin
add_path ~/.config/scripts
add_path ~/go/bin
add_path ~/.cargo/bin

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias car='cat'
alias nv='nvim'
alias tm='tmux-open.sh "$PWD"'
alias ff='fastfetch'
alias py='python'
function lsr() {
    num=${1:-10}
    ls --color -Artls | tail -n $num
}
