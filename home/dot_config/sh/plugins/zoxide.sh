# NOTE: do not use alias to prevent loop on manual 'source .bashrc'
# use 'type zoxide' to check 'zoxide is /usr/bin/zoxide'
z() {
  zoxide "$@"
}

# _completion_loader zoxide
# complete -F _zoxide z
