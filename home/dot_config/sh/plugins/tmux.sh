# Attach to an existing session or create a new session
t() {
  if [ $# -ne 0 ]; then
    tmux "$@"
  elif [ -n "${TMUX:-}" ]; then
    tmux new-session -d
  else
    tmux attach || tmux new-session
  fi
}

# _completion_loader tmux
# complete -F _tmux t
