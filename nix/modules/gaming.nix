{ pkgs, ... }:

{
  programs.steam.enable = true;
  programs.gamescope.enable = true;
  programs.gamemode.enable = true;
  hardware.graphics.enable32Bit = true;

  environment.systemPackages = with pkgs; [ goverlay lutris mangohud ];
}
