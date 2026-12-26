{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    pycharm                                      # successor of jetbrains.pycharm
    python313
    python313Packages.ipython
    uv
  ];
}
