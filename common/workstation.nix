# Shell, editor and development tools.
{ pkgs, ... }:
{
  programs.fish = {
    enable = true;
    shellAliases.y = "yazi";
  };
  programs.zoxide.enable = true;
  programs.nix-ld.enable = true;

  environment.variables = {
    EDITOR = "hx";
    VISUAL = "hx";
  };
  environment.sessionVariables.RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";

  environment.systemPackages = with pkgs; [
    # shell and files
    yazi
    zellij
    git
    curl
    wget
    ripgrep
    fd
    fzf
    eza
    bat
    jq
    file
    unar
    p7zip
    ffmpegthumbnailer
    poppler-utils
    imagemagick
    waypipe
    home-manager

    # editor and language servers
    helix
    nixd
    nixfmt
    clang-tools
    pyright
    ruff
    rust-analyzer
    bash-language-server
    yaml-language-server
    taplo
    vscode-langservers-extracted
    marksman
    markdown-oxide

    # hardware description languages
    slang-server
    verible
    vhdl-ls

    # toolchains
    gnumake
    rustc
    cargo
    rustfmt

    # coding agents
    claude-code
    opencode
    codex

    gh
  ];
}
