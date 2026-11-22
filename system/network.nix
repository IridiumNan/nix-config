{
  networking = {
        hostName = "nixos-thinkpad";
        networkmanager.enable = true;
        proxy = {
                default = "http://127.0.0.1:7890";
                noProxy = "127.0.0.1,localhost,internal.domain,192.168.1.0/24,172.20.10.0/28,100.108.155.32/32,100.94.196.116/32,100.120.81.67/32";
            };
        firewall = {
                enable = true;
                logRefusedPackets = true;
                interfaces =
		{
			wlp0s20f3 = {
                                                # 5901 for wayvnc
                                                # 7890 7891 for clash
                                                # 53317 for localsend
                                                # 8080 opened for test
                		allowedTCPPorts = [ 5900 5901 7890 7891 8080 53317 ];
                		allowedUDPPorts = [ 7890 7891 ];
			};

            enp45s0u2u4 = {
                                                # 5901 for wayvnc
                                                # 7890 7891 for clash
                                                # 53317 for localsend
                                                # 8080 opened for test
                		allowedTCPPorts = [ 5900 5901 7890 7891 8080 53317 ];
                		allowedUDPPorts = [ 7890 7891 ];
                };
                    };
		    trustedInterfaces = [ "tailscale0" "virbr0" ];
            };
        nat = {
                enable = true;
                internalInterfaces = [ "virbr0" ];
            };
    };

}
