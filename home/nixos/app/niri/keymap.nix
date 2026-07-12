{ ... }: {
  programs.niri.settings.binds = {
    # === 应用启动 ===
    "Mod+Return".action.spawn = "kitty";

    # === Noctalia ===
    "Mod+Space".action.spawn = [
      "noctalia"
      "msg"
      "panel-toggle"
      "launcher"
    ];

    "Mod+S".action.spawn = [
      "noctalia"
      "msg"
      "panel-toggle"
      "control-center"
    ];

    "Mod+Comma".action.spawn = [
      "noctalia"
      "msg"
      "settings-toggle"
    ];

    # === niri overview ===
    "Mod+Tab".action.toggle-overview = [ ];
    "Mod+O".action.toggle-overview = [ ];

    # === 窗口基础 ===
    "Mod+Q".action.close-window = [ ];
    "Mod+F".action.maximize-column = [ ];
    "Mod+Shift+F".action.fullscreen-window = [ ];
    "Mod+V".action.toggle-window-floating = [ ];
    "Mod+C".action.center-column = [ ];
    "Mod+Shift+C".action.consume-window-into-column = [ ];
    "Mod+Ctrl+C".action.expel-window-from-column = [ ];

    # === 聚焦移动 ===
    "Mod+Left".action.focus-column-left = [ ];
    "Mod+Right".action.focus-column-right = [ ];
    "Mod+Up".action.focus-window-up = [ ];
    "Mod+Down".action.focus-window-down = [ ];

    "Mod+H".action.focus-column-left = [ ];
    "Mod+L".action.focus-column-right = [ ];
    "Mod+K".action.focus-window-up = [ ];
    "Mod+J".action.focus-window-down = [ ];

    # === 移动窗口 ===
    "Mod+Ctrl+Left".action.move-column-left = [ ];
    "Mod+Ctrl+Right".action.move-column-right = [ ];
    "Mod+Ctrl+Up".action.move-window-up = [ ];
    "Mod+Ctrl+Down".action.move-window-down = [ ];

    "Mod+Ctrl+H".action.move-column-left = [ ];
    "Mod+Ctrl+L".action.move-column-right = [ ];
    "Mod+Ctrl+K".action.move-window-up = [ ];
    "Mod+Ctrl+J".action.move-window-down = [ ];

    # === 调整列宽 / 高度 ===
    "Mod+R".action.switch-preset-column-width = [ ];
    "Mod+Shift+R".action.switch-preset-window-height = [ ];

    "Mod+Minus".action.set-column-width = "-10%";
    "Mod+Equal".action.set-column-width = "+10%";

    "Mod+Shift+Minus".action.set-window-height = "-10%";
    "Mod+Shift+Equal".action.set-window-height = "+10%";

    # === 工作区 ===
    "Mod+1".action.focus-workspace = 1;
    "Mod+2".action.focus-workspace = 2;
    "Mod+3".action.focus-workspace = 3;
    "Mod+4".action.focus-workspace = 4;
    "Mod+5".action.focus-workspace = 5;
    "Mod+6".action.focus-workspace = 6;
    "Mod+7".action.focus-workspace = 7;
    "Mod+8".action.focus-workspace = 8;
    "Mod+9".action.focus-workspace = 9;

    "Mod+Shift+1".action.move-column-to-workspace = 1;
    "Mod+Shift+2".action.move-column-to-workspace = 2;
    "Mod+Shift+3".action.move-column-to-workspace = 3;
    "Mod+Shift+4".action.move-column-to-workspace = 4;
    "Mod+Shift+5".action.move-column-to-workspace = 5;
    "Mod+Shift+6".action.move-column-to-workspace = 6;
    "Mod+Shift+7".action.move-column-to-workspace = 7;
    "Mod+Shift+8".action.move-column-to-workspace = 8;
    "Mod+Shift+9".action.move-column-to-workspace = 9;

    "Mod+Page_Down".action.focus-workspace-down = [ ];
    "Mod+Page_Up".action.focus-workspace-up = [ ];

    "Mod+Shift+Page_Down".action.move-column-to-workspace-down = [ ];
    "Mod+Shift+Page_Up".action.move-column-to-workspace-up = [ ];

    # === 截图 ===
    # 这里不要写 action = screenshot;
    # screenshot 不是 Nix 变量，必须写成 action.screenshot = [];
    "Print".action.screenshot = [ ];

    "Mod+Print".action.screenshot-screen = {
      show-pointer = false;
    };

    "Shift+Print".action.screenshot-window = [ ];

    # === 音量 ===
    "XF86AudioRaiseVolume" = {
      action.spawn = [
        "sh"
        "-c"
        "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05+ -l 1.0 && noctalia msg volume-up || true"
      ];
      allow-when-locked = true;
    };

    "XF86AudioLowerVolume" = {
      action.spawn = [
        "sh"
        "-c"
        "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05- && noctalia msg volume-down || true"
      ];
      allow-when-locked = true;
    };

    "XF86AudioMute" = {
      action.spawn = [
        "sh"
        "-c"
        "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && noctalia msg volume-mute || true"
      ];
      allow-when-locked = true;
    };

    # === 亮度 ===
    "XF86MonBrightnessUp" = {
      action.spawn = [
        "sh"
        "-c"
        "brightnessctl set +5% && noctalia msg brightness-up || true"
      ];
      allow-when-locked = true;
    };

    "XF86MonBrightnessDown" = {
      action.spawn = [
        "sh"
        "-c"
        "brightnessctl set 5%- && noctalia msg brightness-down || true"
      ];
      allow-when-locked = true;
    };

    # === 媒体键 ===
    "XF86AudioPlay".action.spawn = [
      "playerctl"
      "play-pause"
    ];
    "XF86AudioNext".action.spawn = [
      "playerctl"
      "next"
    ];
    "XF86AudioPrev".action.spawn = [
      "playerctl"
      "previous"
    ];
  };
}
