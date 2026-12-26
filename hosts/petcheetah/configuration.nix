{ config, pkgs, ... }:

{
  imports = [
      ./hardware-configuration.nix
      ../../modules/base.nix
      ../../modules/desktop-apps.nix
      ../../modules/desktop-fonts.nix
      ../../modules/desktop-kde.nix
      ../../modules/desktop-media.nix
      ../../modules/desktop-office.nix
      ../../modules/desktop-services.nix
      ../../modules/desktop-xfce.nix
      ../../modules/dev-generic.nix
      ../../modules/dev-python.nix
      ../../modules/group-iniai.nix
      ../../modules/lang-de.nix
      ../../modules/network-teamviewer.nix
      ../../modules/nix-flakes.nix
    ];

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/nvme0n1";
  boot.loader.grub.useOSProber = true;

  networking.hostName = "petcheetah";

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";   # Initial version of this system

  users.users.yvonne = {
    uid = 1971;
    group = "iniai";
    isNormalUser = true;
    description = "Yvonne Saurma-Jeltsch";
    extraGroups = [ "lp" "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  users.users.marijke = {
    uid = 2020;
    group = "iniai";
    isNormalUser = true;
    description = "Marijke Stein";
    extraGroups = [ "lp" "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };
}

