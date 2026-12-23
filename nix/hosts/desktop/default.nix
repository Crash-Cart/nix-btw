{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/common.nix
    ../../modules/niri.nix
    ../../modules/nvidia.nix
    ../../modules/gaming.nix
    ../../modules/vms.nix
  ];

  networking.hostName = "voxmutorum";
  
  environment.systemPackages = with pkgs; [
    hashcat
    claude-desktop
    google-antigravity-cli
  ];

  system.stateVersion = "26.11"; # set once, don't bump on upgrades
}
