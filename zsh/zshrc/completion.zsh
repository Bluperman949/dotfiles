autoload -Uz compinit; compinit

# Reference:
# zstyle <pattern> <style> <value>...
# zstyle ':completion:<function>:<completer>:<command>:<argument>:<tag>'

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' complete-options true

source <(fzf --zsh)
source "$HOME/.local/share/zsh/fzf-tab/fzf-tab.plugin.zsh"
