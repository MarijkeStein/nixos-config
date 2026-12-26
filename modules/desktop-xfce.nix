{ pkgs, ... }:

{
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm = {
    enable = true;
    greeters.slick = {
      enable = true;
      draw-user-backgrounds = false;
      theme.name = "Adwaita-dark";
    };
  };

  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.xkb = {
    layout = "de";
    variant = "";
  };

  # You may need to run "systemctl --user restart xdg-desktop-portal.service" upon changes
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-xapp ];
    config.common = {
      default = "*";
      # xdg-desktop-portal-gnome delegates FileChooser to Nautilus (not installed under XFCE)
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
    };
  };
}
