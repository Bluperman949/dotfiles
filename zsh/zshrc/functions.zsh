#!/usr/bin/zsh

# cat for human eyes
# TODO: fix completion
function show() {
  for i in $@; do
    echo -n "$i "
    if [[ -d $i ]]; then echo '(Directory)'; tree -CaL 1 $i; continue; fi
    t=`file -Lb $i`; echo "($t)"
    if [[ $t =~ text  ]]; then bat -fpp -r:64 $i; continue; fi
    if [[ $t =~ image ]]; then kitten icat $i; continue; fi
    echo "<Can't show this file>"
  done
}

# safe cat
function sat() {
  cat $@ | sed 's/\x1B[[0-9;]\{1,\}[a-Z]//g'
}

# listen to active log file
function listen() {
  if [[ $# -ne 1 ]]; then
    echo "listen takes 1 arg! Recieved: '$@'";
    exit;
  fi

  if [[ -d "$1" ]]; then
    echo "Cannot listen to directory $1"
  else
    echo "Listening to $1"
    tail -f $1 | bat --paging=never -ppl log
  fi
}

# gruvbox color reference
function gruvbox() {
  ref="$HOME/.dotfiles/zsh/gruvbox.txt"
  if [[ $# -ne 0 ]]; then
    cat $ref | grep --color=never "$1"
  else
    cat $ref
  fi
}

# format help page
function bh() {
  bat -l help -p
}
