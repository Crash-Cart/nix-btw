{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.supportedFilesystems = [ "nfs" ];

  networking.networkmanager.enable = true;
  time.timeZone = "America/New_York";

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  services.openssh.enable = true;
  services.tailscale.enable = true;

  programs.zsh = {
    enable = true;
    syntaxHighlighting = {
      enable = true;
      highlighters = [ "main" "brackets" ];
      # patterns = {
      #  "rm -rf *" = "fg=white,bold,bg=red";
      #};
    };
  };

  programs.git.enable = true;
  programs.nix-ld.enable = true;
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  users.users.joey = {
    isNormalUser = true;
    shell = pkgs.zsh; # a package, not the string "zsh"
    extraGroups = [ "wheel" "networkmanager" ];
  };

  # Lists are separated by spaces or newlines, never commas
  environment.systemPackages = with pkgs; [
    # Start build
    bat
    brave
    btop
    claude-code
    curl
    discord
    fastfetch
    file
    fzf
    gh
    helix
    jq
    lazygit
    nmap
    p7zip
    proton-vpn-cli
    python315
    ripgrep
    shellcheck
    sublime4
    starship
    smartmontools
    tealdeer
    trash-cli
    tree
    unzip
    wget
    zed-editor
    zoxide

    # Neovim LSPs
    basedpyright
    ruff
    typescript-language-server
    typescript
    gopls
    marksman
    sqls

    # autocomplete & formatting for editing Neovim + NixOS configs
    lua-language-server
    nixd
    alejandra   # Later Builds

    # MICROSOFT SUCKS
    (symlinkJoin {
      name = "vscode-with-openssl";
      paths = [ vscode ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/code \
          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ openssl ]}
      '';
    })


  ];
}
