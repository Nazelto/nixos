{ ... }: {
  imports = [
    ./programs.nix
    ./service.nix
    ./hardware.nix
    ./nix-settings.nix
    ./boot.nix
    ./network.nix
    ./sddm.nix
    ./nvidia.nix
  ];
}
