{ pkgs, ... }:

{
  users.users.kosi = {
    uid = 2006;
    group = "family";
    isNormalUser = true;
    description = "Konstantin Stein";
    extraGroups = [ "lp" "networkmanager" "wheel" ];
    packages = with pkgs; [
      protonup-qt
      steam-run
    ];
  };
}
