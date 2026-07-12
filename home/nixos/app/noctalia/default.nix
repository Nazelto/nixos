{ ... }: {

  imports = [
    ./bar
    ./wallpaper.nix
  ];
  programs.noctalia = {
    enable = true;

    settings = {
      location = {
        auto_locate = false;
        address = "Shanghai,China";
      };

      theme = {
        mode = "dark";
        source = "community";
        community_palette = "Rose Pine Moon";
      };

      backdrop = {
        enabled = true;
        blur_intensity = 0.85;
        tint_intensity = 0.55;
      };
      plugins = {
        enabled = [
          "noctalia/translator"
          "noctalia/timer"
          "noctalia/bongocat"
        ];

        source = [
          {
            name = "official";
            kind = "git";
            location = "https://github.com/noctalia-dev/official-plugins";
            auto_update = false;
          }
        ];
      };
    };
  };
}
