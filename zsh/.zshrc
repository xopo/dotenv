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

export HOST="home mb2pro"


[ -f "$HOME/.zsh_local" ] && source "$HOME/.zsh_local"
[ -f "$HOME/.config/zsh/.zsh_aliases" ] && source "$HOME/.config/zsh/.zsh_aliases"
[ -f "$HOME/.config/zsh/.zsh_work" ] && source "$HOME/.config/zsh/.zsh_work"

function sesh-sessions() {
  {
    exec </dev/tty
    exec <&1
    local session
    session=$(sesh list -t -c | fzf --height 40% --reverse --border-label ' sesh ' --border --prompt '⚡  ')
    zle reset-prompt > /dev/null 2>&1 || true
    [[ -z "$session" ]] && return
    sesh connect $session
  }
}

opencode() {
  local opendir="$HOME/container/code"
  local projectdir="$HOME/learn/go/go-gallery"
  local containerdir="/web/go-mp3"
  local img="go-gallery"
  local rebuild=false
  local cmd_args=()
  local container="opencode"

  #check flags 
  for arg in "$@"; do 
    if [[ "$arg" == "--rebuild" ]]; then
      echo "rebuild flag found"
      rebuild=true
    else 
      cmd_args+=("$arg")
    fi
  done



  if $rebuild || ! podman image exists "$img" 2>/dev/null; then 
    echo "Building $img..."
    podman build -t "$img" "$opendir" || return 1 
  fi 

  podman run -it --rm \
    -p 4000:4000 \
    --name "$container" \
    -v "$projectdir:$containerdir" \
    -w $containerdir \
    "$img"
}

eval "$(zoxide init zsh)"
alias odw="watchexec -e odin -- odin run ."

sread () {
	if [[ -z "$1" ]]
	then
		echo "Usage: read_slow <file>"
		return 1
	fi
	while IFS= read -r line
	do
		echo "$line"
		sleep 0.15
	done < "$1"
}

# allow lazydocker to work with podman
alias docker=podman
export DOCKER_HOST=unix://$(podman machine inspect --format '{{.ConnectionInfo.PodmanSocket.Path}}')    
