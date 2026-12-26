{ pkgs, ... }:

{
  users.users.marijke = {
    uid = 2020;
    group = "family";
    isNormalUser = true;
    description = "Marijke Stein";
    extraGroups = [ "cdrom" "lp" "networkmanager" "scanner" "wheel" ];
    shell = pkgs.fish;
  };
}
