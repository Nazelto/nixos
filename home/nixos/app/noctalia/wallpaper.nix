{ config, ... }:

{
  programs.noctalia = {
    settings = {
      wallpaper = {
        enabled = true;
        # /home/nixos要改成自己的名字
        directory = "${config.home.homeDirectory}/nixos/wallpaper";

        default.path = "${config.home.homeDirectory}/nixos/wallpaper/" + "【哲风壁纸】伊蕾娜-涂鸦墙少女.png";
        fill_mode = "crop";

        # 切换动画
        transition = [
          "disc"
          "fade"
          "wipe"
          "honeycomb"
          "zoom"
          "stripes"
        ];

        transition_duration = 1200;
        transition_on_startup = false;

        # 自动循环

        automation = {
          enabled = true;

          interval_seconds = 180;
          # random = 随机
          # alphabetical = 按文件名顺序循环
          order = "random";

          recursive = true;
        };
      };
    };
  };
}
