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
      # window-rules = [
      #   {
      #     matches = [
      #       {
      #         app-id = "^kitty$";
      #       }
      #     ];
      #     geometry-corner-radius = mkRadius 14.0;
      #     clip-to-geometry = true;
      #     opacity = 0.85;
      #     draw-border-with-background = false;
      #
      #     border = {
      #       enable = false;
      #       width = 2;
      #
      #       active.color = "#f5c2e7";
      #       inactive.color = "#6c7086";
      #     };
      #
      #     background-effect = {
      #       blur = true;
      #       xray = true;
      #       noise = 0.03;
      #       saturation = 1.4;
      #     };
      #
      #     popups = {
      #       geometry-corner-radius = mkRadius 10.0;
      #       opacity = 0.95;
      #
      #       background-effect = {
      #         blur = true;
      #         xray = false;
      #       };
      #     };
      #   }
      # ];
    };
  };
}
