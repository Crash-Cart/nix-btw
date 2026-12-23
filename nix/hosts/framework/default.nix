{
  imports = [
    ./hardware-configuration.nix # generate this on the Framework
    ../../modules/common.nix
    ../../modules/niri.nix
  ];

  networking.hostName = "framework";

  services.fwupd.enable = true;
  services.power-profiles-daemon.enable = true;

  system.stateVersion = "26.11"; # set once, don't bump on upgrades
}
