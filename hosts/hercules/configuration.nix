{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/boot-systemd.nix
    ../../modules/desktop-apps.nix
    ../../modules/desktop-fonts.nix
    ../../modules/desktop-kde.nix
    ../../modules/desktop-office.nix
    ../../modules/desktop-xfce.nix
    ../../modules/group-family.nix
    ../../modules/lang-de.nix
    ../../modules/mount-of1-pub.nix
    ../../modules/network-nfs.nix
    ../../modules/network-ssh.nix
    ../../modules/nix-autoupgrade.nix
    ../../modules/users-kosi.nix
    ../../modules/users-marijke.nix
  ];

  boot.blacklistedKernelModules = [ "nouveau" ];

  environment.sessionVariables.NVD_BACKEND = "direct";

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      libva
      nvidia-vaapi-driver
      nvtopPackages.nvidia
    ];
  };

  hardware.nvidia.open = true;

  networking.hostName = "hercules";

  programs.steam = {
    enable = true;
    dedicatedServer.openFirewall = true;
    remotePlay.openFirewall = true;
  };

  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  services.openssh.settings.PermitRootLogin = "yes";

#   services.xserver.enable = true;
#   services.xserver.displayManager.lightdm.enable = true;
#   services.xserver.desktopManager.xfce.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
#   services.xserver.xkb = {
#     layout = "de";
#     variant = "";
#   };

  system.stateVersion = "25.05";   # Initial version of this system
}

