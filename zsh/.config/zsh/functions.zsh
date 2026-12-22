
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
  local cfg=".opencode"
  [[ -f "$cfg" ]] || {
    echo "Expeciting to find .opencode in local directory, but not found"
    return 1
  }
  local rebuild=false
  local -a cmd_args=()

  echo "Building using opencode container from :$opendir"

  source "$cfg"
  local projectdir="$PWD"
  local CODE_CONFIG="/home/coder/"
  local OPENCODE_PASSWORD="sugiopen."

  #check flags 
  for arg in "$@"; do 
    if [[ "$arg" == "--rebuild" ]]; then
      echo "rebuild flag found"
      rebuild=true
    else 
      cmd_args+=("$arg")
    fi
  done

  local old_id=""
  if podman image exists "$IMAGE" 2>/dev/null; then
    old_id=$(podman image inspect --format '{{.Id}}' "$IMAGE")
  fi

  if [[ "$rebuild" == true ]] || [[ -z "$old_id" ]]; then
    echo "Building $IMAGE..."
    local build_tag="${IMAGE}-build"
    if ! podman build --pull -t "$build_tag" "$opendir"; then
      podman rmi -f "$build_tag" >/dev/null 2>&1
      return 1
    fi

    local new_id
    new_id=$(podman image inspect --format '{{.Id}}' "$build_tag") || return 1

    if [[ -n "$old_id" && "$new_id" == "$old_id" ]]; then
      echo "Image unchanged, keeping existing $IMAGE"
      podman rmi "$build_tag" >/dev/null
    else
      podman tag "$build_tag" "$IMAGE"
      podman rmi "$build_tag" >/dev/null
      podman image prune -f >/dev/null
    fi
  else
    echo -e "\treuse existing, no rebuild\n"
  fi

  echo "containerdir: ${CONTAINER_DIR}"
  echo "projectdir: ${projectdir}"

  podman run -it --rm \
    --replace \
    -p "$PORT:$PORT" \
    --name "$CONTAINER_NAME" \
    --env "OPENCODE_PASSWORD=$OPENCODE_PASSWORD" \
    -v "$PROJECT_DIR:$CONTAINER_DIR" \
    -v "$HOME/.config/opencode/skills:$CODE_CONFIG.config/opencode/skills:ro" \
    -v "$HOME/.config/opencode/AGENTS.md:$CODE_CONFIG.config/opencode/AGENTS.md:ro" \
    -w "$CONTAINER_DIR" \
    "$IMAGE" \
    "${cmd_args[@]}"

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


toMp3() {
  if [[ -z "$1" ]]; then 
    echo "Error, you need to add an imput video (mp4) to be converted"
    return 1
  fi 

  input_file="$1"
  desired_name="${2:-$(basename "$input_file" .mp4)}"
  output_name="${desired_name}.mp3"
  echo "desired name is ${desired_name}\n\n"
  echo "output name is ${output_name}\n\n"

  if [[ ! -f "$input_file" ]]; then 
    echo "Error: Input file '$input_file' not found"
  fi

  echo "Converting '$input_file' to '$output_name' ..."
  ffmpeg -i "$input_file" -vn -ar 44100 -ac 2 -ab 192k -f mp3 "$output_name"
  
  if [[ $? -eq 0 ]]; then 
    echo "Conversion completed."
  else 
    echo "Converion failes"
  fi
}

function yy() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}


emoji() {
  emojis=$(curl -sSL 'https://git.io/JXXO7')
    selected_emoji=$(echo "$emojis" | fzf)
    if [[ -n "$selected_emoji" ]]; then
        echo -n "$selected_emoji" | pbcopy
        echo "Copied $selected_emoji to clipboard"
    else
        echo "No emoji selected"
    fi
}


vv() {
  select config in e nvim 
  do NVIM_APPNAME=nvim-$config nvim $@;break;done
}


read_slow() {
  if [[ -z "$1" ]]; then 
    echo "Usage: read_slow <file>"
    return 1
  fi
  while IFS= read -r line; do
    echo "$line"
    sleep 0.05
  done < "$1"
}
