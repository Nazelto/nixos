{ pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    package = pkgs.kitty;

    font = {
      name = "CaskaydiaCove Nerd Font";
      size = 12;
    };

    settings = {
      # Wayland / niri 环境
      linux_display_server = "wayland";

      ################################################################
      # TokyoNight Moon - Saturated Like
      ################################################################

      # 背景保持 TokyoNight Moon 的深蓝紫基调，但稍微压暗一点，
      # 这样高饱和前景色会更突出，不会灰蒙蒙。
      background = "#1f2335";
      foreground = "#dbe7ff";

      # 关键：透明度不要太低，否则会被 niri / wallpaper / blur 洗灰
      background_opacity = "0.98";
      dynamic_background_opacity = "yes";

      # 建议关闭 kitty 侧 blur，请让 compositor 自己处理
      # 如果 niri/noctalia 有 tint/blur，这里开 blur 很容易灰
      background_blur = 0;

      # 防止 faint / inactive 文本变灰
      dim_opacity = "1.0";
      inactive_text_alpha = "1.0";

      # 窗口外观

      hide_window_decorations = "yes";
      window_padding_width = 12;
      placement_strategy = "center";
      remember_window_size = "no";
      initial_window_width = 1100;
      initial_window_height = 700;

      # 鼠标与复制

      copy_on_select = "clipboard";
      strip_trailing_spaces = "smart";

      # 光标

      cursor_shape = "beam";
      cursor_blink_interval = "0.5";
      cursor_stop_blinking_after = 8;

      # 高亮蓝白光标
      cursor = "#b4f9f8";
      cursor_text_color = "#1f2335";

      # 提示

      enable_audio_bell = "no";
      confirm_os_window_close = 0;

      # Tab 样式

      tab_bar_edge = "top";
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";
      tab_bar_min_tabs = 2;
      active_tab_font_style = "bold";
      inactive_tab_font_style = "normal";

      # 高饱和 TokyoNight Moon tab
      active_tab_foreground = "#1f2335";
      active_tab_background = "#7aa2ff";

      inactive_tab_foreground = "#aab7ff";
      inactive_tab_background = "#30395f";

      tab_bar_background = "#1b1f30";

      ################################################################
      # Selection
      ################################################################

      selection_foreground = "#ffffff";
      selection_background = "#3d59a1";

      ################################################################
      # URL / Border
      ################################################################

      url_color = "#4ff4ff";

      active_border_color = "#7aa2ff";
      inactive_border_color = "#30395f";
      bell_border_color = "#ffcc66";

      ################################################################
      # TokyoNight Moon Saturated ANSI Colors
      ################################################################

      # black
      color0 = "#1b1f30";

      # red
      color1 = "#ff5c7a";

      # green
      color2 = "#b8ff70";

      # yellow
      color3 = "#ffd166";

      # blue
      color4 = "#7aa2ff";

      # magenta
      color5 = "#c77dff";

      # cyan
      color6 = "#4ff4ff";

      # white
      color7 = "#c8d7ff";

      # bright black / gray
      color8 = "#5f6fa8";

      # bright red
      color9 = "#ff6f91";

      # bright green
      color10 = "#caff80";

      # bright yellow
      color11 = "#ffe08a";

      # bright blue
      color12 = "#91b4ff";

      # bright magenta
      color13 = "#d69cff";

      # bright cyan
      color14 = "#8fffff";

      # bright white
      color15 = "#ffffff";

      ################################################################
      # Extended accent colors
      ################################################################

      # orange
      color16 = "#ff9e64";

      # deeper red
      color17 = "#ff3864";
    };

    keybindings = {
      "ctrl+shift+equal" = "change_font_size all +1.0";
      "ctrl+shift+minus" = "change_font_size all -1.0";
      "ctrl+shift+backspace" = "change_font_size all 0";

      "ctrl+shift+t" = "new_tab";
      "ctrl+shift+w" = "close_tab";
      "ctrl+shift+left" = "previous_tab";
      "ctrl+shift+right" = "next_tab";

      "ctrl+shift+h" = "launch --location=hsplit";
      "ctrl+shift+s" = "launch --location=vsplit";
    };
  };

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.caskaydia-cove
  ];
}
