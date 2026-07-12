{ pkgs, lib, ... }:
let
  newer = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "8c91a71d13451abc40eb9dae8910f972f979852f";
    hash = "sha256-fnzKKPvS+oieI/pTzotA5tkoM47EB1NpaBcgk4R97hE=";
  };
  nixpkgs = import newer { inherit (pkgs) system; };
  inkscape = nixpkgs.inkscape;
in
{
  home.packages = lib.mkAfter [ inkscape ];
}
