alias grep='grep --color=auto'
alias ls='ls --color=auto'
alias lss='ls -lAhGS --color=always'
alias la='ls -A --color=always'
alias cu='cd ..'
alias tree='tree -Ca -I .git --filelimit=40'

# git
alias gs='git status'
alias ga='git add'
alias gd='git diff'
alias gmit='git commit -m '
alias gog='git-graph -m simple -n 40'
alias gogl='git-graph -m simple'
alias gogh="git log --format='%H %s'"

# programming
alias py='python'
alias gw='./gradlew'
alias zb='zig build'
alias zbl='zig build -l'

# quick management of dotfiles
alias vconf='cd ~/.dotfiles/nvim; nvim'
alias cdd='cd ~/.dotfiles'
alias lndot='~/.dotfiles/lndot.sh'

alias findfont="fc-list ':' file | grep -i"

# pretty please?
alias pls='sudo $(fc -nl -1)'
