{
  hardware.nvidia.open = true;
  services.xserver.videoDrivers = [ "nvidia" ]; # needed on Wayland too
}
