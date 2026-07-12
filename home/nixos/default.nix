{ pkgs, ... }:

{
  imports = [
    ./font
    ./LSP
    ./custom_cfg_file
    ./ssh
    ./app
  ];
  # home.username = "nixos";
  # home.homeDirectory = "/home/nixos";
  # 用户级软件：你日常用的 CLI 工具放这里
  home.packages = with pkgs; [
    ripgrep
    fd
    fzf
    eza
    bat
    btop
    jq
    yq
    direnv
    zoxide
    starship

    # 开发常用
    gcc
    gnumake
    pkg-config
    openssl

    # 语言工具，按需删改
    nodejs
    python3
    uv
    # rustup
    qq
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
  };
  programs.home-manager.enable = true;
  programs.vscode = {
    enable = true;
  };
  programs.git = {
    enable = true;
    settings = {
      users = {
        name = "nazelto";
        email = "1500465005@qq.com";
      };
    };
    settings = {
      init.defaultBranch = "main";
      pull.rebase = false;
      core.editor = "nvim";
    };
  };

  programs.fish = {
    enable = true;
  };

  programs.zsh = {
    enable = true;

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "eza -lah --icons";
      la = "eza -a --icons";
      ls = "eza --icons";
      cat = "bat";
      grep = "rg";
      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      update = "sudo nix flake update /etc/nixos && sudo nixos-rebuild switch --flake /etc/nixos#nixos";
    };

    initContent = ''
      eval "$(zoxide init zsh)"
    '';
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    enableFishIntegration = true;

    # fzf 默认查找来源
    defaultCommand = "fd --hidden --follow --exclude .git";

    # 全局只放 UI，不建议全局写 --preview
    defaultOptions = [
      "--height=80%"
      "--layout=reverse"
      "--border"
      "--info=inline"
      "--preview-window=right:60%:wrap"
    ];

    # Ctrl-t 文件选择时带 preview
    fileWidgetCommand = "fd --hidden --follow --exclude .git";
    fileWidgetOptions = [
      "--preview 'if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat --style=numbers --color=always --line-range=:200 {} 2>/dev/null || file {}; fi'"
    ];
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # 不要随便改。第一次启用 home-manager 时的版本。
  home.stateVersion = "26.05";
}
