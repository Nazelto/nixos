{ ... }:
let
  mkRadius = radius: {
    top-left = radius;
    top-right = radius;
    bottom-left = radius;
    bottom-right = radius;
  };
in
{
  programs.niri = {
    settings = {
      layer-rules = [
        {
          matches = [
            { namespace = "^waymon$"; }
          ];

          geometry-corner-radius = mkRadius 12.0;

          background-effect = {
            blur = true;
            xray = true;
            noise = 0.02;
            saturation = 1.5;
          };
        }
      ];
    };
  };
}
