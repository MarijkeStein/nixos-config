{ ... }:

{
  # Harden the kernel against ASLR bypasses, BPF exploits, IP spoofing, and source routing attacks
  boot.kernel.sysctl = {
    # Kernel exposure
    "kernel.dmesg_restrict" = 1;
    "kernel.kptr_restrict" = 2;

    # ASLR
    "kernel.randomize_va_space" = 2;

    # BPF JIT hardening
    "net.core.bpf_jit_harden" = 2;

    # Filesystem hardening
    "fs.protected_hardlinks" = 1;
    "fs.protected_symlinks" = 1;

    # Network: reverse path filtering
    "net.ipv4.conf.all.rp_filter" = 1;
    "net.ipv4.conf.default.rp_filter" = 1;

    # Network: disable redirects and source routing
    "net.ipv4.conf.all.accept_redirects" = 0;
    "net.ipv4.conf.all.accept_source_route" = 0;
    "net.ipv4.conf.all.send_redirects" = 0;
    "net.ipv4.conf.default.accept_redirects" = 0;
    "net.ipv4.conf.default.send_redirects" = 0;
    "net.ipv6.conf.all.accept_redirects" = 0;
    "net.ipv6.conf.default.accept_redirects" = 0;

    # Network: SYN flood protection
    "net.ipv4.tcp_syncookies" = 1;

    # Network: ignore broadcast pings
    "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      22
    ];
    allowedUDPPorts = [];
    allowPing = true;
    logRefusedConnections = true;
  };

  security.apparmor = {
    enable = true;
    killUnconfinedConfinables = true;
  };

  security.audit.enable = true;

  security.auditd.enable = true;

  security.forcePageTableIsolation = true;

  security.protectKernelImage = true;

  security.sudo.execWheelOnly = true;

  services.fail2ban = {
    enable = true;
    bantime = "24h";
    bantime-increment = {
      enable = true;
      multipliers = "1 2 4 8 16 32 64";
      maxtime = "168h";
      overalljails = true;
    };
    maxretry = 5;
  };
}
