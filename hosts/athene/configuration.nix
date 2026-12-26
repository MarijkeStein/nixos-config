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
    ../../modules/desktop-office.nix
    ../../modules/desktop-xfce.nix
    ../../modules/dev-generic.nix
    ../../modules/group-family.nix
    ../../modules/lang-de.nix
    ../../modules/mount-of1-pub.nix
    ../../modules/network-nfs.nix
    ../../modules/network-ssh.nix
    ../../modules/nix-autoupgrade.nix
    ../../modules/users-caro.nix
    ../../modules/users-marijke.nix
  ];

  networking.hostName = "athene";

  services.openssh.settings.PermitRootLogin = "yes";

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.extraConfig = {
    "10-bluez" = {
      "monitor.bluez.properties" = {
        "bluez5.enable-sbc-xq" = true;
        "bluez5.enable-msbc" = true;
        "bluez5.enable-hw-volume" = true;
        "bluez5.roles" = [ "hsp_hs" "hsp_ag" "hfp_hf" "hfp_ag" "a2dp_sink" "a2dp_source" ];
        };
      };
    };
  };

  services.xserver.displayManager.lightdm.background = ../../artwork/sunflower.jpg;

  system.stateVersion = "25.11";   # Initial version of this system
}
