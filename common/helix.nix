# Helix language config: ship helix/languages.toml and link it into the
# user's config directory, replacing any unmanaged copy.
{ config, ... }:
let
  user = "nixos";
  home = config.users.users.${user}.home;
in
{
  environment.etc."helix/languages.toml".source = ../helix/languages.toml;

  systemd.tmpfiles.rules = [
    "d ${home}/.config 0755 ${user} users -"
    "d ${home}/.config/helix 0755 ${user} users -"
    "L+ ${home}/.config/helix/languages.toml - - - - /etc/helix/languages.toml"
  ];
}
