{
  config,
  lib,
  pkgs,
  ...
}:

let
  baseConfig =
    if config.programs.niri.finalConfig == null then "" else config.programs.niri.finalConfig;

  kittyLiquidGlassConfig = ''
    window-rule {
        match app-id="^kitty$"
        opacity 0.9
        background-effect {
            blur true
            xray true
            liquid-glass {
                refraction-strength 32.0
                power-factor 10
                refraction-power 3.0
                glow-weight 0.1
                edge-lighting 0.4
                saturation 1
                vibrancy 0.1
                adaptive-dim 0.25
                adaptive-boost 0.25
                physical-refraction 0
                lens-distortion 0.2
                fringing 1
                edge-thickness 0.3
            }
        }
    }
  '';
in
{
  xdg.configFile.niri-config.source = lib.mkForce (
    pkgs.writeText "niri-config-with-kitty-liquid-glass.kdl" ''
      ${baseConfig}

      ${kittyLiquidGlassConfig}
    ''
  );
}
