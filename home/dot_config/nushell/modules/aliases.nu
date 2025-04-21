# NOTE: aliases and nushell are not available with sudo
# https://github.com/nushell/nushell/issues/8099

# TODO: replace with native nushell commands where possible

# Confirm before overwriting
alias cp = cp --interactive

# Print sizes in powers of 1024
alias df = df --human-readable

# Show with human-readable units
alias free = free --human

# Color matches
alias grep = grep --color=auto

# List all files with colors, human-readable sizes and long format
alias la = ls --all --long

# Print each PATH entry on a separate line
alias path = echo $env.PATH

# Reload the configuration
alias reload = exec nu
