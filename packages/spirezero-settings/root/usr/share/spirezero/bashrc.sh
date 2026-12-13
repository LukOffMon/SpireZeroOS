# Ajustes de terminal de SpireZero OS (se cargan desde /etc/bash.bashrc).
# Para desactivarlos: crea el archivo ~/.config/spirezero/sin-ajustes-bash
[[ $- != *i* ]] && return
[[ -e "$HOME/.config/spirezero/sin-ajustes-bash" ]] && return

command -v starship >/dev/null && eval "$(starship init bash)"
command -v zoxide   >/dev/null && eval "$(zoxide init bash)"
command -v direnv   >/dev/null && eval "$(direnv hook bash)"
[[ -r /usr/share/fzf/key-bindings.bash ]] && . /usr/share/fzf/key-bindings.bash
[[ -r /usr/share/fzf/completion.bash ]]   && . /usr/share/fzf/completion.bash

if command -v eza >/dev/null; then
    alias ls='eza --icons=auto --group-directories-first'
    alias ll='eza -l --icons=auto --git --group-directories-first'
    alias la='eza -la --icons=auto --git --group-directories-first'
fi
command -v bat >/dev/null && alias cat='bat --paging=never --style=plain'
alias actualizar='sudo pacman -Syu'
