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
    # 全局窗口设置
    settings = {
      # debug = {
      #   disable-cursor-plane = [ ];
      # };
      layout = {
        gaps = 8;

        focus-ring.enable = false;
        focus-ring = {
          width = 2;

          active.gradient = {
            from = "#7aa2f7"; # TokyoNight blue
            to = "#bb9af7"; # TokyoNight magenta/purple
            angle = 45;
            "relative-to" = "workspace-view";
            "in'" = "oklch longer hue";
          };
          # focus-ring 的 inactive 主要在多显示器时可见
          inactive.color = "#414868";

          # 有窗口 urgent 时，比如 IM / 终端 bell
          urgent.color = "#f7768e";
        };
        border = {
          enable = false;
          width = 2;

          active.color = "#89b4fa";
          inactive.color = "#45475a";
          urgent.color = "#f38ba8";
        };

        shadow = {
          enable = true;
          softness = 30;
          spread = 10;
          offset = {
            x = 0;
            y = 0;
          };

          color = "#7aa2f7aa";
          inactive-color = "#00000044";
        };
      };
      blur = {
        enable = true;
        passes = 3;
        noise = 0.02;
        saturation = 1.5;
      };
      window-rules = [
        {
          geometry-corner-radius = mkRadius 12.0;
          clip-to-geometry = true;

          # 全局窗口透明度
          opacity = 0.9;
          # 透明窗口 + CSD时，避免边框背景出现实心矩形
          draw-border-with-background = false;

          background-effect = {
            blur = true;

            xray = true;

            noise = 0.02;
            saturation = 1.5;
          };

          popups = {
            geometry-corner-radius = mkRadius 10.0;
            opacity = 0.85;

            background-effect = {
              blur = true;
              xray = false;

              noise = 0.02;
              saturation = 1.5;
            };
          };
        }
      ];
    };
  };
}
