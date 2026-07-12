{ pkgs, lib, ... }: {
  programs.regreet.enable = false;
  services.greetd.enable = false;
  services.displayManager.gdm.enable = lib.mkForce false;
  services.displayManager = {
    defaultSession = "niri";
    sddm = {
      enable = true;
      wayland.enable = true;
      theme = "catppuccin-mocha-mauve";
      settings.Theme = {
        CursorTheme = "Bibata-Modern-Ice";
        CursorSize = 24;
      };
      settings.Users = {
        RememberLastUser = true;
      };
    };
  };
  services.logind.settings.Login = {
    IdleAction = "ignore";
  };
  environment.systemPackages = with pkgs; [
    bibata-cursors
    (catppuccin-sddm.override {
      flavor = "mocha";
      accent = "mauve";
    })
  ];

}
