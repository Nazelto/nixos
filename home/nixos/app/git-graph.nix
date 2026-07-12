{ pkgs, ... }:
let
  source = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "891eaa77f0eed53352194677991bd30978f9b0ad";
    hash = "sha256-zLfvU5+FhNZVpdpAdCToKbxvJMtGWPOw1xfjkV45od0=";
  };
  nixpkgs = import source {
    system = pkgs.system;
  };
in
{
  home.packages = with nixpkgs; [
    git-graph
  ];
}
