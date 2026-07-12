{ pkgs, lib, ... }:
let
  flavors = pkgs.fetchFromGitHub {
    owner = "yazi-rs";
    repo = "flavors";
    rev = "0f9204bc948c8313963f5c9d571a82edc201f8aa";
    hash = "sha256-qWNArjWuxWL+rOjLzyIniW5hJgWiAWTCgXmMXJpaWZE=";
  };
in
{

  programs.yazi = {
    enable = true;
    enableFishIntegration = true;
    shellWrapperName = "yy";
    theme = lib.importTOML ./theme.toml;
    keymap = lib.importTOML ./keymap.toml;
    settings = lib.importTOML ./yazi.toml;
    extraPackages = with pkgs; [
      file
      fd
      ripgrep
      fzf
      zoxide
      jq

      # 预览相关
      poppler
      ffmpegthumbnailer
      imagemagick
      unar
      ouch
      glow
    ];
  };
  xdg.configFile."yazi/flavors/catppuccin-mocha.yazi".source = "${flavors}/catppuccin-mocha.yazi";
  xdg.configFile."yazi/flavors/dracula.yazi".source = "${flavors}/dracula.yazi";
}
