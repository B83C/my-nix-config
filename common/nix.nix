{
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    # cache.nixos.org and its key are added by NixOS itself.
    substituters = [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store?priority=30"
      "https://nix-cache.fossi-foundation.org"
    ];
    trusted-public-keys = [
      "nix-cache.fossi-foundation.org:3+K59iFwXqKsL7BNu6Guy0v+uTlwsxYQxjspXzqLYQs="
    ];
  };

  nixpkgs.config.allowUnfree = true;
}
