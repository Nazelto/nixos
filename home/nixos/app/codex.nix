{ pkgs, ... }:
let
  nixpkgsSrc = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "3d46470bb3030020f7e1361f33514854f5bfa86d";
    # hash = "sha256-j9uBlHI0eJ9zWU9IlF6SlBBPdeJu30hcvar31IRKHpw=";
    hash = "sha256-PkBPmP5ofNtunCU7/tfn6wi9OLlzFGcHAqqmY+/mwUI=";
  };
  nixpkgs = import nixpkgsSrc {
    system = pkgs.system;
    config = {
      allowUnfree = true;
    };
  };
in
{
  programs.codex = {
    enable = true;
    package = nixpkgs.codex;
  };
}
