# Environment
if (which hx) != [] {
    $env.EDITOR = "hx"
} else if (which nvim) != [] {
    $env.EDITOR = "nvim"
} else if ($env.EDITOR == "") {
    $env.EDITOR = "vi"
}
$env.VISUAL = $env.EDITOR
$env.config.buffer_editor = $env.EDITOR

# source ~/.cargo/env.nu
const cargo_path = ($nu.home-path | path join .cargo/env.nu)
const cargo = if ($cargo_path | path expand | path exists) { $cargo_path } else { null }
source $cargo

# mkdir ~/.local/share/atuin/ # init.nu
atuin init --disable-up-arrow nu | save ($nu.default-config-dir | path join atuin.nu) --force

zoxide init nushell | save -f ($nu.default-config-dir | path join zoxide.nu) --force
