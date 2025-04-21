shell="{{ .shell }}"

main() {
  if [ ! -d ~/.config/"$shell" ]; then
    return
  fi
  local file
  for file in ~/.config/{"$shell"/*,sh/*/*}.sh; do
    # shellcheck disable=SC1090
    source "$file"
  done
}

main "$@"
unset main

if [ -f ~/.cargo/env ]; then
  # shellcheck disable=SC1090
  source ~/.cargo/env
fi

# if [ -d ~/bin ]; then
#   pathmunge ~/bin after
# fi

if [ -d "$HOME/.local/bin" ]; then
  pathmunge "$HOME/.local/bin" after
fi

if command -v mise >/dev/null; then
  eval "$(mise activate "$shell")"
fi
if command -v atuin >/dev/null; then
  eval "$(atuin init --disable-up-arrow "$shell")"
fi
if command -v direnv >/dev/null; then
  eval "$(direnv hook "$shell")"
fi
if command -v starship >/dev/null; then
  eval "$(starship init "$shell")"
fi
if command -v zoxide >/dev/null; then
  eval "$(zoxide init "$shell")"
fi

if [ -f "$HOME/.${shell}rc.local" ]; then
  # shellcheck disable=SC1090
  source "$HOME/.${shell}rc.local"
fi

# Environment
if command -v hx >/dev/null; then
  EDITOR=hx
elif command -v nvim >/dev/null; then
  EDITOR=nvim
else
  EDITOR="${EDITOR:-vi}"
fi

export EDITOR
export VISUAL="${VISUAL:-$EDITOR}"
