# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

[[ ! -f /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme ]] || source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


function remove_node_modules() {
  find . -type d -name node_modules -exec rm -rf {} +
}

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi


ZSH_HOME="$HOME/.config/zsh"

[ -f "$ZSH_HOME/local.zsh" ] && source "$ZSH_HOME/local.zsh"
[ -f "$HOME/.zsh_local" ] && source "$HOME/.zsh_local"
[ -f "$ZSH_HOME/functions.zsh" ] && source "$ZSH_HOME/functions.zsh"
[ -f "$ZSH_HOME/aliases.zsh" ] && source "$ZSH_HOME/aliases.zsh"
[ -f "$ZSH_HOME/work.zsh" ] && source "$ZSH_HOME/work.zsh"


