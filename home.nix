{
  inputs,
  config,
  pkgs,
  ...
}:

{
  imports = [ home/nixos ];
  home.username = "nixos";
  home.homeDirectory = "/home/nixos";
  home.packages = with pkgs; [
    fastfetch
    btop
    kitty
    evtest
  ];

  home.stateVersion = "26.05";
}
