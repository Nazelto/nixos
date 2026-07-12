{ ... }: {
  programs.niri = {
    settings = {
      # 根据自己的显示器作相应
      outputs."eDP-1" = {
        mode = {
          width = 1920;
          height = 1080;
          refresh = 60.000;
        };
        scale = 1.0;
      };
    };
  };
}
