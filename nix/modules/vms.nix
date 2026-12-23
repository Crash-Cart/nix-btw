{
  virtualisation.libvirtd.enable = true;
  virtualisation.libvirtd.qemu.swtpm.enable = true;
  programs.virt-manager.enable = true;

  users.users.joey.extraGroups = [ "libvirtd" ]; # merges with common.nix
}
