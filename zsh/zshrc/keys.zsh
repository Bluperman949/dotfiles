bindkey -v # vim-style binding preset

bindkey '^[[H' beginning-of-line  # home
bindkey '^[[F' end-of-line        # end
bindkey '^[[1;5C' forward-word    # Ctrl+Right
bindkey '^[[1;5D' backward-word   # Ctrl+Left

bindkey '^?' backward-delete-char       # Backspace
bindkey -M vicmd '^[[3~' vi-delete-char # Delete {n}

bindkey '^P' up-line-or-history
bindkey '^N' down-line-or-history

# unbind easy accidental presses
bindkey -r '^K'
bindkey -r '^J'
bindkey -r '^H'
bindkey -M vicmd -r '~'

export KEYTIMEOUT=1

# Ctrl+Z toggles suspend/resume
function .fg() {
  fg && zle accept-line
}
zle -N .fg
bindkey '^Z' .fg
