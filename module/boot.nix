{ pkgs, lib, ... }:
let
in
{
  # Bootloader.
  boot = {
    loader = {
      systemd-boot.enable = lib.mkForce false;
      grub = {
        enable = true;
        # UEFI需要改为 nodev
        device = "nodev";
        useOSProber = true;
        efiSupport = true;

        # theme
        # theme = "${pkgs.kdePackages.breeze-grub}/grub/themes/breeze";
        # 背景图(/home/your-name)
        # splashImage = "/home/nixos/nixos-config/wallpaper/【哲风壁纸】二次元-动漫-卡翠娜.png";

        configurationLimit = 10;
        #BIOS 模式下的图形分辨率
        #gfxmodeBios = "auto";
        gfxpayloadBios = "keep";
        #UEFI需要打开
        # 关键：写入 \EFI\BOOT\BOOTX64.EFI
        efiInstallAsRemovable = true;

        # 名字随便，HP BIOS 不一定显示
        # efiBootloaderId = "GRUB";
      };

      # efi.efiSysMountPoint = "/boot";
      timeout = lib.mkForce 5;
      efi.canTouchEfiVariables = lib.mkForce false;
      grub2-theme = {
        enable = true;
        # 可选：tela / vimix / stylish / whitesur
        theme = "tela";

        # 可选：color / white / whitesur
        icon = "color";

        # VMware 里先用 1080p 最稳
        # 可选：1080p / 2k / 4k / ultrawide / ultrawide2k
        screen = "1080p";

        footer = true;

        # 如果 1080p 显示不合适，再打开这个
        # customResolution = "1280x800";
        #
      };
    };
    plymouth = {
      enable = true;
      # theme = "rings";
      # themePackages = with pkgs; [
      #   (adi1090x-plymouth-themes.override {
      #     selected_themes = [ "rings" ];
      #   })
      # ];
    };
    consoleLogLevel = 3;
    initrd.verbose = false;
    kernelParams = [
      "quiet"
      "splash"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];
  };
}
