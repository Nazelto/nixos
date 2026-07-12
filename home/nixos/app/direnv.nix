{ ... }: {
  programs.direnv = {
    enable = true;
    nix-direnv = {
      enable = true;
    };
  };
  xdg.configFile."direnv/direnvrc".text = ''
    layout_uv_project(){
      export UV_CACHE_DIR="$PWD/.uv/cache"
      export UV_PYTHON_INSTALL_DIR="$PWD/.uv/python"
      export UV_PYTHON_BIN_DIR="$PWD/.uv/bin"
      export PATH="$PWD/.uv/bin:$PATH"
    }
  '';
}
