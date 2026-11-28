# nix-config

    flake.nix       hosts list
    common/         shared by every machine
    modules/        optional features (wsl.nix)
    hosts/<name>/   per-machine settings

Apply:    sudo nixos-rebuild switch --flake ~/nix-config#wsl
Update:   nix flake update
Format:   nixfmt <files>

New host: create hosts/<name>/default.nix (with nixpkgs.hostPlatform and
system.stateVersion), add it to flake.nix, and `git add` it. Flakes ignore
untracked files.
