{ pkgs, ... }:

{
  # Not recommended on mobile devices with slow network

  system.autoUpgrade = {
    enable = true;
    allowReboot = false;
    dates = "daily";
    randomizedDelaySec = "30min";
  };
}
