{ ... }: {
  imports = [ ./widget ];
  programs.noctalia = {
    settings = {
      bar.order = [ "main" ];
      bar.main = {
        enabled = true;
        position = "top";
        reserve_space = true;
        start = [
          "launcher"
          "wallpaper"
          "workspaces"
        ];
        center = [ "clock" ];
        end = [
          "bongo"
          "media"
          "tray"
          "notifications"
          "clipboard"
          "network"
          "bluetooth"
          "volume"
          "brightness"
          "control-center"
          "session"
          "battery"
        ];
      };
    };

  };

}
