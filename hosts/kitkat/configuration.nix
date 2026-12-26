{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/boot-systemd.nix
    ../../modules/desktop-apps.nix
    ../../modules/desktop-services.nix
    ../../modules/desktop-xfce.nix
    ../../modules/lang-us.nix
    ../../modules/network-nfs.nix
    ../../modules/network-wifi.nix
    ../../modules/nix-flakes.nix
    ../../modules/security-fido2.nix
  ];

  networking.hostName = "kitkat";

  programs.niri.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  system.stateVersion = "26.05";   # Initial version of this system

  users.users."marijke" = {
    isNormalUser = true;
    description = "Marijke Stein";
    extraGroups = [ "lp" "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
    shell = pkgs.fish;
  };
}
