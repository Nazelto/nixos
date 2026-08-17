{
  config,
  pkgs,
  inputs,
  ...
}:

{
  home.packages = with pkgs; [
    wl-clipboard
    cliphist
    xwayland-satellite

    #   kitty
    #   fuzzel
    #   brightnessctl
    #   playerctl
  ];

  programs.niri = {
    enable = true;
    package = inputs.niri-glass.packages.${pkgs.stdenv.hostPlatform.system}.niri-glass;
    settings = {
      prefer-no-csd = true;

      spawn-at-startup = [
        #  { command = [ "xwayland-satellite" ]; }
        { command = [ "noctalia" ]; }
        # { command = [ "wl-paste" "--watch" "cliphist" "store" ]; }
      ];

      layer-rules = [
        {
          matches = [
            { namespace = "^noctalia-backdrop"; }
          ];

          place-within-backdrop = true;
        }

      ];
      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 24;
      };
    };
  };

  imports = [
    ./global.nix
    ./kitty.nix
    ./keymap.nix
    ./outputs.nix
    ./inputs.nix
    ./waymon.nix
    ./liquid-glass-kitty.nix
  ];
}
