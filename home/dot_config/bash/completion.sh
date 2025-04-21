# # Add tab completion for SSH hostnames based on ~/.ssh/config, ignoring wildcards
# if [[ -e "$HOME/.ssh/config" ]]; then # [[ -d "$HOME/.ssh/config.d" ]]
#   complete -o "default" -o "nospace" -W "$(grep "^Host" ~/.ssh/config | grep -v "[?*]" | cut -d " " -f2- | tr ' ' '\n')" scp sftp ssh
# fi

# TODO: check /usr/share/bash-completion/bash_completion is sourced
# /etc/bash_completion
# /etc/profile.d/bash_completion.sh

# TODO(bash): https://carapace-sh.github.io/carapace-bin/setup.html
