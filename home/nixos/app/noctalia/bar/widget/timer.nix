{ ... }: {
  programs.noctalia = {
    settings = {
      desktop_widgets = {
        enabled = true;
        schema_version = 2;
        widget_order = [
          "timer_main"
        ];
        widget = {
          timer_main = {
            type = "noctalia/timer:timer";
            # 位置，按屏幕逻辑分辨率调
            cx = 130.0;
            cy = 130.0;

            box_width = 0.0;
            box_height = 0.0;
            rotation = 0.0;

            settings = {
              # 秒数：300 = 5 分钟
              duration = 300;

              color = "primary";
              show_progress = true;

              # 通用桌面 widget 背景
              background = true;
              background_color = "surface";
              background_radius = 16.0;
              background_padding = 12.0;
            };
          };
        };
      };
    };
  };
}
