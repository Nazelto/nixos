{ inputs, pkgs, ... }: {
  imports = [ inputs.niri-glass.nixosModules.default ];
  programs.niri-glass = {
    enable = true;
  };
}
