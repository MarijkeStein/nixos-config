{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/boot-grub.nix
    ../../modules/desktop-apps.nix
    ../../modules/desktop-fonts.nix
    ../../modules/desktop-kde.nix
    ../../modules/desktop-latex.nix
    ../../modules/desktop-media.nix
    ../../modules/desktop-office.nix
#    ../../modules/desktop-scanner.nix  # temp. disabled due to Gtk2 EOL
    ../../modules/desktop-xfce.nix
    ../../modules/dev-generic.nix
    ../../modules/dev-generic-extra.nix
    ../../modules/group-family.nix
    ../../modules/lang-de.nix
    ../../modules/mount-of1-pub.nix
    ../../modules/network-debug.nix
    ../../modules/network-nfs.nix
    ../../modules/network-ssh.nix
    ../../modules/nix-autoupgrade.nix
    ../../modules/nix-flakes.nix
    ../../modules/users-marijke.nix
  ];

  boot.kernelModules = [ "sg" ];

  fileSystems."/mnt/scratch" = {
    device = "/dev/sdb2";
    fsType = "ext4";
  };

  networking.hostName = "venus";

  services.openssh.settings.PermitRootLogin = "yes";

  system.stateVersion = "25.05";   # Initial version of this system
}

