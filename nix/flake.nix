{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    claude-desktop.url = "github:aaddrick/claude-desktop-debian";
    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, antigravity-nix, claude-desktop, ... }: {
    nixosConfigurations = {
      voxmutorum = nixpkgs.lib.nixosSystem {
        modules = [
          ./hosts/desktop
          {
            nixpkgs.overlays = [
              claude-desktop.overlays.default
              antigravity-nix.overlays.default
            ];
          }
        ];
      };
      framework = nixpkgs.lib.nixosSystem { modules = [ ./hosts/framework ]; };
    };
  };
}
