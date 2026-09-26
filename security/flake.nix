{
  description = "Security and penetration testing tools";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    nixosModules.default = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        # Web application testing
        burpsuite
        ffuf
        gobuster
        # TODO: re-enable when nixpkgs fixes the build.
        # Currently broken on Python 3.14 / setuptools >=81 because
        # dirsearch 0.4.3's setup.py imports `pkg_resources` (removed
        # from setuptools 81). See lib/core/installation.py upstream.
        # python3Packages.dirsearch
        wfuzz
        nuclei
        testssl
        curl

        # Web fingerprinting / WAF detection
        whatweb
        wafw00f
        nikto

        # Recon & network scanning
        nmap
        masscan
        rustscan

        # DNS enumeration
        dnsenum
        dnsrecon
        fierce
        whois

        # Wordlists
        seclists
        wordlists

        # Password attacks & cracking
        thc-hydra
        medusa
        john
        hashcat
        hashid

        # Exploitation frameworks & databases
        exploitdb
        metasploit

        # Network capture & analysis
        tcpdump
        tshark
        wireshark
        netcat-openbsd
        socat
        hping

        # Utilities
        jq
      ];

      # Allow wireshark group members to capture packets without root
      programs.wireshark.enable = true;
    };
  };
}
