{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    bat
    borgbackup
    borgmatic
    bottom
    curl
    direnv
    eza
    fastfetch
    fend
    file
    fish
    git
    gnupg
    helix
    htop
    killall
    mc
    mmv
    nix-direnv
    nix-index
    ox
    pciutils
    smartmontools
    starship
    tree
    unzip
    usbutils
    wget
    zellij
    zip
  ];

  i18n.defaultLocale = "de_DE.UTF-8";

  networking.networkmanager.enable = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-generations +5";
    persistent = true;
    randomizedDelaySec = "3h";
  };

  nixpkgs.config.allowUnfree = true;

  programs.bash.enable = true;
  programs.bash.shellAliases = {
    la = "eza -ahl";
  };

  programs.fish.enable = true;
  programs.fish.shellAliases = {
    la = "eza -ahl";
  };

  services.smartd = {
    enable = true;
    autodetect = true;
  };

  time.timeZone = "Europe/Berlin";
}
