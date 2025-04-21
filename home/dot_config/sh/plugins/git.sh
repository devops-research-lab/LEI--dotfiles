# Run git with arguments or display short status with branch name
g() {
  if [ $# -ne 0 ]; then
    git "$@"
  else
    git status --short --branch
  fi
}

# _completion_loader git
# complete -F _git g

# https://stackoverflow.com/a/24665529/7796750
if hash __git_complete 2>/dev/null; then
  __git_complete g __git_main
fi
