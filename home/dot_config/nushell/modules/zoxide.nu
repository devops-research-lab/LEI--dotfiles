# export alias z = zoxide

# # https://www.nushell.sh/cookbook/external_completers.html#zoxide-completer
# let zoxide_completer = {|spans|
#     $spans | skip 1 | zoxide query -l ...$in | lines | where {|x| $x != $env.PWD}
# }

# {
#     z => $zoxide_completer
#     zi => $zoxide_completer
# }

# # TODO: https://www.nushell.sh/cookbook/external_completers.html#alias-completions
# {
#     __zoxide_z => $zoxide_completer
#     __zoxide_zi => $zoxide_completer
# }
