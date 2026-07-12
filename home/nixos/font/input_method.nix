{ pkgs, lib, ... }: {

  i18n.inputMethod = {
    enable = true;
    type = lib.mkForce "fcitx5";
    fcitx5 = {
      addons = with pkgs; [
        fcitx5-rime
        qt6Packages.fcitx5-chinese-addons
        fcitx5-gtk
        kdePackages.fcitx5-configtool
        kdePackages.fcitx5-qt
      ];
      waylandFrontend = true;
    };
  };
}
