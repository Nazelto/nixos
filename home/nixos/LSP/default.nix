{ pkgs, ... }: {
  home.packages = with pkgs; [
    # lua
    lua-language-server
    stylua

  ];
  imports = [
    ./nix_lsp.nix
  ];
}
