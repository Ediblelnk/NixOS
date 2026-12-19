set default-list := true

COLOR := "\\033[1;36m"
NO_COLOR := "\\033[0m"

notify text:
    @echo -e "{{COLOR}}[info]: {{text}}{{NO_COLOR}}"

build:
    @just stow
    @just notify "building system"
    @sudo nixos-rebuild switch --flake .

dry:
    @just notify "dry-building system"
    @sudo nixos-rebuild dry-build --flake .

update:
    @just notify "updating packages"
    @sudo nix flake update --flake .

upgrade:
    @just update
    @just build

powerwash:
    @just notify "powerwashing system"
    @sudo nix-collect-garbage -d

stow:
    @just notify "stowing files"
    @stow links -v -t ~

create:
    @just notify "creating home directories"
    @~/.scripts/create.sh

install:
    @just notify "performing first time setup"
    @just stow
    @just create
    @just build
