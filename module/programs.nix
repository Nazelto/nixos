{ pkgs, ... }: {
  programs.git = {
    enable = true;
    config = {
      user.name = "nazelto";
      user.email = "1500465005@qq.com";
    };
  };
  # programs.niri = {
  #   enable = true;
  #   package = pkgs.niri;
  # };
  programs.niri-glass = {
    enable = true;
  };
  programs.clash-verge = {
    enable = true;
    tunMode = true;
    serviceMode = true;
    #   group = "wheel";
    autoStart = false;
  };
  programs.nix-ld.enable = true;
  environment.systemPackages = with pkgs; [
    efibootmgr
    vlang
    clang
    typora

  ];
}
