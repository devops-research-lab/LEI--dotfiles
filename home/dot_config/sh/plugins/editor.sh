# Open editor with arguments or in current directory
e() {
  local editor="${VISUAL:-${EDITOR:-editor}}"
  if [ -z "$editor" ]; then
    printf >&2 '%s\n' "EDITOR is empty or not set"
    exit 1
  fi
  if [ $# -ne 0 ]; then
    $editor "$@"
  else
    $editor .
  fi
}

# _completion_loader "$EDITOR"
# complete -F "_$EDITOR" e
