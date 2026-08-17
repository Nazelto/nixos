{
  description = "v-analyzer package for home-manager";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs =
    { self, nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystem = f: nixpkgs.lib.genAttrs systems (system: f system);
    in
    {
      packages = forAllSystem (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          v-analyzer = pkgs.stdenvNoCC.mkDerivation {
            pname = "v-analyzer";
            version = "0.0.6";
            src = pkgs.fetchurl {
              url = "https://github.com/vlang/v-analyzer/releases/download/0.0.6/v-analyzer-linux-x86_64.zip";
              hash = "sha256-vAoq+VAF+DJ5WVVTWR/xRiMtxfWXJ3CSY2h1d81vJRQ=";
            };
            nativeBuildInputs = with pkgs; [ unzip ];
            unpackPhase = ''
              runHook preUnpack
              unzip "$src"
              runHook postUnpack
            '';
            installPhase = ''
              runHook preInstall
              install -Dm755 v-analyzer $out/bin/v-analyzer
              runHook postInstall
            '';
          };
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.v-analyzer;
        }
      );
      homeModules.default =
        {
          pkgs,
          config,
          lib,
          ...
        }:
        let
          cfg = config.programs.v-analyzer;
          tomlFormat = pkgs.formats.toml { };
          default_settings = {
            custom_vroot = "${pkgs.vlang}/lib";
            inlay_hints = {
              enable = true;
            };
            code_lens = {
              enable = true;
            };
          };
        in
        {
          options.programs.v-analyzer = {
            enable = lib.mkEnableOption "v-analyzer language server";

            package = lib.mkOption {
              type = lib.types.package;
              default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
              description = "The v-analyzer package to install.";
            };

            settings = lib.mkOption {
              type = tomlFormat.type;
              default = { };
              description = "Settings written to v-analyzer/config.toml.";
            };
          };

          config = lib.mkIf cfg.enable {
            home.packages = [

              pkgs.vlang
              cfg.package
            ];

            xdg.configFile."v-analyzer/config.toml".source = tomlFormat.generate "v-analyzer-config.toml" (
              lib.recursiveUpdate default_settings cfg.settings
            );
          };
        };
    };
}
