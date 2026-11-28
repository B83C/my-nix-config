# Settings specific to this one machine.
{
  environment.sessionVariables.MESA_D3D12_DEFAULT_ADAPTER_NAME = "Intel";
  programs.fish.shellInit = "fish_add_path --path /opt/oss-cad-suite/bin";

  nixpkgs.hostPlatform = "x86_64-linux";
  system.stateVersion = "26.05";
}
