# Settings shared by every machine.
{ pkgs, ... }:
{
  imports = [
    ./nix.nix
    ./workstation.nix
    ./helix.nix
  ];

  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
  };

  services.openssh = {
    enable = true;
    ports = [ 2224 ];
  };
}
