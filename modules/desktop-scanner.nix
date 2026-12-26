{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (xsane.override { gimpSupport = true; })
  ];

  hardware.sane.enable = true;
  hardware.sane.extraBackends = [ pkgs.sane-airscan ];
}
