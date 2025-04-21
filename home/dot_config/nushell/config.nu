# Configuration

# NOTE: nushell setup differs from the one documented here:
# https://carapace-sh.github.io/carapace-bin/setup.html#nushell

# https://www.nushell.sh/book/custom_completions.html#external-completions
let carapace_completer = {|spans|
    carapace $spans.0 nushell ...$spans | from json
}
let completer = {|spans|
    # https://github.com/nushell/nushell/issues/8483
    # if the current command is an alias, get it's expansion
    let expanded_alias = (scope aliases | where name == $spans.0 | get -i 0 | get -i expansion)
    let spans = (if $expanded_alias != null  {
        # put the first word of the expanded alias first in the span
        $spans | skip 1 | prepend ($expanded_alias | split row " " | take 1)
    } else { $spans })

    match $spans.0 {
        # ls => $ls_completer
        # git => $git_completer
        _ => $carapace_completer
    } | do $in $spans
}
$env.config.completions.external = {
    enable: true
    max_results: 100
    completer: $completer
}

$env.config.edit_mode = "emacs" # or "vi"
$env.config.history.max_size = 5_000_000
$env.config.show_banner = false
$env.config.table.mode = "none"

# # Define module and source search path
# const NU_LIB_DIRS = [
#   "~/.config/nushell/scripts"
# ]
# source myscript.nu

source ($nu.default-config-dir | path join aliases.nu)

# $env.path ++= ["~/bin"]
$env.path ++= ["~/.local/bin"]

# use std/util "path add"
# path add "~/.local/bin"
# path add ($env.CARGO_HOME | path join "bin")

# Direnv
# https://direnv.net/docs/hook.html#nushell
# $env.config.hooks.env_change.PWD = (
#     $env.config.hooks.env_change.PWD | append (source nu-hooks/nu-hooks/direnv/config.nu)
# )

# Mise
# https://mise.jdx.dev/installing-mise.html#nushell
let mise_path = $nu.default-config-dir | path join mise.nu
^mise activate nu | save $mise_path --force

# Atuin
source ($nu.default-config-dir | path join atuin.nu)

# Starship
# https://starship.rs/#nushell
# https://github.com/nushell/nu_scripts/blob/main/modules/prompt/starship.nu
mkdir ($nu.data-dir | path join vendor/autoload)
starship init nu | save -f ($nu.data-dir | path join vendor/autoload/starship.nu)

# Zoxide
# https://github.com/ajeetdsouza/zoxide#installation
source ($nu.default-config-dir | path join zoxide.nu)

use modules *

# TODO: source nu-themes/tokyo-night.nu
# source ~/nu_scripts/themes/nu-themes/tokyo-storm.nu

const local_path = ($nu.default-config-dir | path join local.nu)
# if ($local_path | path expand | path exists) { source $local_path }
const local = if ($local_path | path expand | path exists) { $local_path } else { null }
source $local
