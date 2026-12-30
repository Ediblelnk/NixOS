PROMPT_DIRTRIM=2
PROMPT_COMMAND='PS1_CMD1=$(git branch --show-current 2>/dev/null)'; PS1='\[\e[91;1m\]󰉋 \w \[\e[93m\] ${SHLVL} \[\e[92m\] $? \[\e[94m\] ${PS1_CMD1}\n\[\e[39m\] \[\e[0m\]'

BAT_THEME="ansi"

alias icat="kitty +kitten icat"
alias ls="ls -A"

eval "$(devenv hook bash)"

# only fetch for base shell and kitty
if [ $SHLVL -eq 1 ] && grep -q "kitty" <<< "$(readlink /proc/$PPID/exe)"; then
  fastfetch
  echo
fi
