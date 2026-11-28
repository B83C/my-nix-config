{ config, lib, pkgs, ... }:

{
  networking.hostName = "wsl"; # Gives this machine a unique name
  wsl.enable = true;
  wsl.defaultUser = "nixos";

  system.stateVersion = "26.05";
}
