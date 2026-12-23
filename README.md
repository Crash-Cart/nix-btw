# Homelab 

## NixOS Files

> Currently contains flake and segregated modules for different machines. 

nix
* commands.txt
* nixos-config
    * flake.nix
    * hosts - selects modules to use when running flake rebuild
        * desktop
            * default.nix
        * framework
            * default.nix
    * modules
        * common.nix - Want on all machines
        * gaming.nix - enables steam
        * niri.nix - Want on all machines (so far) but a little delecate, so was segregated
        * nvidia.nix - Hardware specific
        * vms.nix - Enable virtualization

## Dots

- Niri Config - just the way I like it.
- zshrc - with preferences, aliases, and such
- nvim - see [my nvim config](https://github.com/Crash-Cart/nvim)
- ghostty - I wanna see my wallpaper!
