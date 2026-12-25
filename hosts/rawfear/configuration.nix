{ config, pkgs, ... }:

{
  imports = [
    ../../modules/base.nix
    ../../modules/boot-systemd.nix
    ../../modules/lang-de.nix
    ../../modules/group-iniai.nix
    ../../modules/nix-flakes.nix
    ../../modules/server-ai.nix
    ../../modules/server-security.nix
  ];

  networking.firewall = {
    enable = true;

    allowedTCPPorts = [
      22
    ];

    allowedUDPPorts = [];

    allowPing = true;
  };

  networking.hostName = "de-fsn01-rawfear";

  nix.settings.trusted-users = [ "root" "marijke" ];

  services.openssh = {
    enable = true;
    settings = {
      AllowUsers = [ "marijke" "yvonne" ];
      KbdInteractiveAuthentication = false;

      # Enable Post-Quantum Key Exchange Algorithms
      KexAlgorithms = [
        "mlkem768x25519-sha256"
        "sntrup761x25519-sha512@openssh.com"
        "curve25519-sha256"
        "curve25519-sha256@libssh.org"
      ];

      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  system.stateVersion = "26.05";   # Initial version of this system

  users.mutableUsers = true; # Users can change their password

  users.users.marijke = {
    description = "Marijke Stein";
    uid = 2020;
    group = "ai";
    extraGroups = [ "wheel" ];
    initialHashedPassword = "$6$K.VzaEaMT228tBA5$Di5OoWQzUNTHDnE2IPNj7n6AyzeqIEeRI3p9NFpKjxsnTKwg7uyDPFfxR3uio/fCU25D0wb0xOymti5jWvU3B1";  # temporary only, save your time to brute-force it :)
    isNormalUser = true;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFG3K8Qyjl/UMT+nimrNw6tHg/3285xi0KEUI0iGDdpw marijke@venus"
    ];
    packages = with pkgs; [
    ];
    shell = pkgs.fish;
  };

  users.users.yvonne = {
    description = "Yvonne";
    uid = 2026;
    group = "ai";
    isNormalUser = true;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ3NqIhCoS+c0J3KsJ1a+xeXcNXbrik9Cix1qqo9MwWb yvonne@petcheetah"
    ];
  };

  users.users.root = {
    hashedPassword = "!"; # Login disabled
  };
}
