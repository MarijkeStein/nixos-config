{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    beam28Packages.erlang
    gleam
  ];
}
