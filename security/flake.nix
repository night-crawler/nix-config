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
        python3Packages.dirsearch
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
