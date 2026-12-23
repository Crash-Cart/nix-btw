{ pkgs, ... }:

{
  programs.niri.enable = true;
  programs.dux-shell.enable = true;
  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "niri";
  };

  hardware.graphics.enable = true;
  hardware.bluetooth.enable = true;
  services.printing.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  fonts.packages = with pkgs; [ nerd-fonts.hack noto-fonts-color-emoji ];

  environment.shellAliases = {
    clc = "wl-copy";
    clp = "wl-paste";
  };

  environment.systemPackages = with pkgs; [
    ghostty
    wl-clipboard
    xwayland-satellite
    zed-editor
  ];
}
