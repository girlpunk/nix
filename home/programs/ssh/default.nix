_: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        IdentitiesOnly = "yes";
        IdentityFile = "~/.ssh/id_mldsa44_ed25519";

        #IdentityAgent = "~/.1password/agent.sock";

        KexAlgorithms = "mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com";
        PubkeyAcceptedAlgorithms = "ssh-mldsa44-ed25519,ssh-mldsa44-ed25519-cert,ecdsa-sha2-nistp384";

        controlPersist = "5m";
        controlMaster = "auto";
        #addKeysToAgent = "yes";
        #forwardAgent = true;

        compression = false;
        serverAliveInterval = 0;
        serverAliveCountMax = 3;
        hashKnownHosts = false;
        userKnownHostsFile = "~/.ssh/known_hosts";
        controlPath = "~/.ssh/master-%r@%n:%p";
      };
      "minos" = {
        hostname = "192.168.42.24";
        forwardAgent = true;
      };
      "10.101.15.2" = {
        forwardAgent = true;
      };
      "github.com" = {
        User = "git";
        IdentityFile = "~/.ssh/id_ecdsa_p384";
        IdentitiesOnly = "yes";
      };
      "10.0.5.1" = {
        User = "vyos";
        IdentityFile = "~/.ssh/id_ecdsa_p384";
        IdentitiesOnly = "yes";
      };
    };
  };

  services.ssh-agent.enable = true;
}
