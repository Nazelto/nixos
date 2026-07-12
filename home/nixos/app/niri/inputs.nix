{ ... }: {
  programs.niri.settings = {
    input = {
      mouse = {
        # 鼠标速度
        accel-speed = 0.1;
        # adaptive 有加速度
        # flat 线性
        accel-profile = "flat";
      };
    };
  };
}
