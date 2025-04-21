# dotfiles

## Install

Manually install [`chezmoi`](https://www.chezmoi.io/install/) and run this command
to clone using SSH:

```bash
GITHUB_USERNAME=LEI
chezmoi init --apply --interactive git@github.com:$GITHUB_USERNAME/dotfiles.git
```

Or automatically install `chezmoi` and clone using HTTPS:

```bash
GITHUB_USERNAME=LEI
URL="https://raw.githubusercontent.com/$GITHUB_USERNAME/dotfiles/refs/heads/main/install.sh"
curl -LSs "$URL" | sh -s -- --interactive $GITHUB_USERNAME
# or
wget -qO- "$URL" | sh -s -- --interactive $GITHUB_USERNAME
```

## Usage

Print diff:

```bash
chezmoi diff --exclude=scripts
```

Update and apply:

```bash
chezmoi update --apply
```

## Develop

Alpine:

```bash
podman run -it --name=alpine --rm alpine:latest
```

macOS:

<!-- Arch: sudo pacman -S xorg-xhost && xhost + -->
<!-- Windows: /mnt/wslg/.X11-unix:/tmp/.X11-unix -->
```bash
podman run -it --name=macos --device=/dev/kvm -p=50922:10022 -v=/tmp/.X11-unix:/tmp/.X11-unix -e="DISPLAY=:0" docker.io/sickcodes/docker-osx:sequoia
```

Termux:

```bash
podman run -it --name=termux --rm docker.io/termux/termux-docker:x86_64
```
