{ pkgs, ... }:

{
  home.packages = with pkgs; [
    git
    neovim
    gcc
    gnumake
    ripgrep
    fd
    tree-sitter
    # lsp
    # python
    basedpyright
    pyrefly
    ruff
    #nix
    nixd
    nixfmt
    stylua
    prettier
    #bash
    bash-language-server
    shellcheck
    shfmt
    # rust
    rust-analyzer
    rustfmt
    clippy
    # zip
    unzip

  ];
}
