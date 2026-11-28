{ config, lib, pkgs, ... }:

{
  imports = [
    ./workstation.nix
  ];

  nix.settings.extra-substituters = [ "https://fossi-foundation.org" ];
  nix.settings.extra-trusted-public-keys = [ "nix-cache.fossi-foundation.org:3+K59iFwXqKsL7BNu6Guy0v+uTlwsxYQxjspXzqLYQs=" ];

  services.openssh.enable = true;
  services.openssh.ports = [ 2224 ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;
}

