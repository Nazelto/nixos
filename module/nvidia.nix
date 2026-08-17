{ config, pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  # 添加 nvidia驱动
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    # Wayland、PRIME 通常需要
    modesetting.enable = true;

    # RTX 20、GTX 16 以及更新显卡设为 true
    open = true;

    # 安装 nvidia-settings
    nvidiaSettings = true;

    # 默认就是 stable，这一行可以省略
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
}
