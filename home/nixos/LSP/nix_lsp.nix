{ pkgs, ... }: {
  home.packages = with pkgs; [
    # lsp
    nixd
    # Formatter
    nixfmt
    # linter
    statix
    deadnix

  ];
}
