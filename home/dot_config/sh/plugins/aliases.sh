# Allow aliases with sudo
alias sudo="sudo "

# Confirm before overwriting
alias cp="cp --interactive"

# Print sizes in powers of 1024
alias df="df --human-readable"

# Show with human-readable units
alias free="free --human"

# Color matches
alias grep="grep --color=auto"

# List all files with colors, human-readable sizes and long format
alias la="ls --all --color=auto --human-readable -l"

# Print each PATH entry on a separate line
alias path='echo -e ${PATH//:/\\n}'

# Reload the shell (i.e. invoke as a login shell)
alias reload='exec ${SHELL} -l'
