{ pkgs, lib, ... }:
let
  nixpkgsSrc = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "c4013e501c048ae7c4a8940c92837636042bf6c3";
    # hash = "sha256-j9uBlHI0eJ9zWU9IlF6SlBBPdeJu30hcvar31IRKHpw=";
    hash = "sha256-9b2xGt5CAd6WriPJOZs/EYXq9fGVCeoisYo1P3nhL2Y=";
  };
  acpSrc = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "7525d999cd850b9a488817abc89c75dc733acf17";
    hash = "sha256-4IHyyLgLBdKefkljdKod4IMn023pQiDXAWJA187cmdY=";
  };
  nixpkgs = import nixpkgsSrc {
    system = pkgs.system;
    config = {
      allowUnfree = true;
    };
  };
  acp-nixpkgs = import acpSrc {
    system = pkgs.stdenv.hostPlatform.system;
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
  home.packages = [
    acp-nixpkgs.codex-acp
  ];
}
