[ -f "$HOME/.shellrc" ] && . "$HOME/.shellrc"

HISTFILE="$HOME/.bash_history"
HISTSIZE=100000
HISTFILESIZE=100000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

case $- in
  *i*)
    history -a
    ;;
esac

if [ -f "$HOME/.bashrc.local" ]; then
  . "$HOME/.bashrc.local"
fi
