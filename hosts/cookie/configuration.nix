{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/boot-systemd.nix
    ../../modules/desktop-apps.nix
    ../../modules/desktop-fonts.nix
    ../../modules/desktop-kde.nix
    ../../modules/desktop-latex.nix
    ../../modules/desktop-media.nix
    ../../modules/desktop-office.nix
    ../../modules/desktop-xfce.nix
    ../../modules/dev-generic.nix
    ../../modules/dev-generic-extra.nix
#     ../../modules/dev-gleam.nix
    ../../modules/dev-python.nix
    ../../modules/group-family.nix
    ../../modules/lang-de.nix
    ../../modules/mount-of1-pub.nix
    ../../modules/network-debug.nix
    ../../modules/network-firewall.nix
    ../../modules/network-nfs.nix
    ../../modules/network-ssh.nix
    ../../modules/network-wifi.nix
    ../../modules/nix-flakes.nix
    ../../modules/users-bieni.nix
    ../../modules/users-caro.nix
    ../../modules/users-marijke.nix
  ];

  services.xserver.displayManager.lightdm.background = ../../artwork/WorldCityLightSpace.jpg;

  networking.hostName = "cookie";

  services.openssh.settings.PermitRootLogin = "yes";

  system.stateVersion = "25.05";   # Initial version of this system
}

