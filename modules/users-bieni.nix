{ ... }:

{
  users.users.bieni = {
    uid = 1980;
    group = "family";
    isNormalUser = true;
    description = "Sabine Stein";
    extraGroups = [ "lp" "networkmanager" "wheel" ];
  };
}
