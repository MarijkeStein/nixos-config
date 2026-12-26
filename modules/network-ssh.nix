{ ... }:

{
  services.openssh = {
    enable = true;
    settings = {
      AllowAgentForwarding = false;
      AllowTcpForwarding = true;

      # Restrict to strong authenticated-encryption ciphers only
      Ciphers = [
        "chacha20-poly1305@openssh.com"
        "aes256-gcm@openssh.com"
        "aes128-gcm@openssh.com"
      ];

      # Disconnect after number of unanswered keepalive probes
      ClientAliveCountMax = 2;

      # Send keepalive probes to detect dead connections
      ClientAliveInterval = 300;

      # Restrict to modern, strong key-exchange algorithms
      KexAlgorithms = [
        "curve25519-sha256"
        "curve25519-sha256@libssh.org"
        "diffie-hellman-group16-sha512"
        "diffie-hellman-group18-sha512"
      ];

      # Disconnect unauthenticated sessions
      LoginGraceTime = 30;

      # Max. authentication attempts per connection
      MaxAuthTries = 3;

      # Disable X11 display forwarding
      X11Forwarding = false;
    };
  };
}
