{ lib, ... }:
{
  imports = [
    ./programs.nix
    ./service.nix
    ./hardware.nix
    ./nix-settings.nix
    ./boot.nix
    ./network.nix
    ./nvidia.nix
  ];

  # COSMIC provides the complete desktop session and its own greeter.
  services.displayManager.gdm.enable = lib.mkForce false;
  services.displayManager.cosmic-greeter.enable = true;
  services.displayManager.defaultSession = "cosmic";

  services.logind.settings.Login = {
    IdleAction = "ignore";
  };
}
