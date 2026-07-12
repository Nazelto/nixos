{ pkgs, ... }:

{
  home.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    # 中文友好
    sarasa-gothic
  ];

  fonts.fontconfig = {
    enable = true;

    defaultFonts = {
      sansSerif = [
        "Noto Sans CJK SC"
        "Sarasa Gothic SC"
      ];

      serif = [
        "Noto Serif CJK SC"
      ];

      monospace = [
        "Sarasa Mono SC"
        "Noto Sans Mono CJK SC"
      ];

      emoji = [
        "Noto Color Emoji"
      ];
    };
  };
  imports = [ ./input_method.nix ./gnome_ex.nix ];
}
