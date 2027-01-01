{
  config,
  inputs,
  pkgs,
  ...
}: {
  # Add ~/.local/bin to PATH
  environment.localBinInPath = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users = {
    users.sam = {
      isNormalUser = true;
      extraGroups = [
        "adm"
        "dialout"
        "docker"
        "i2c"
        "lpadmin"
        "networkmanager"
        "nm-openvpn"
        "systemd-network"
        "users"
        "wheel"
        "wireshark"
      ];
      openssh = {
        authorizedKeys.keys = [
          "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVA6+tpEM9Y9VDB8/ELB05MJxtbiK52pteF7mRm+iuc46ezx5/7dOJ62aFGq+hRRqHtIGJtJf6R53fVu7bcL0iPAxyLJspytfRcD1mIdkipT/nIx7a7vF09jA6Uq4CBuGG0Cz3Vl/LgEWEljIuEguhsvJYf4x80wPm/bp25eMl5RqMgNR0rXkiTWBBVNvMs0pks7WGP55H8Ec2VIpijGwWKf5bRyL8vhL4kLBLTAOtpdv/hm+bdXxqlOwu1t1D0JATYXo8Ykze8bniagUVLC+rDHqW3jwOfnt/LrhRrl1PxVF2KUs4PzGp5f0Mb+DXrsCk5cEYPauBrnHz7WoSQ0l6eri7H/keKdPjpEH1W4yuApggDzbniJNFnP4y2sbWfYY8n0jcd2MFkTMRRu8vIbwMeWZavYmjvcQN2x7TwQacrMnSn2Y7MHhmxNV3/H7jndM4qbN/tdxagVafnItXmwYJjoBR0FX3CPnh6wfeTzcHkLk0LDOdImG3hHLReyWB1CUXcefjWgiI9qj6c8gYMwBtrRxanor/qMD+CcMROEdRMWGT0SRbNuG/hVMMJtC+3kSNGIjnHGmdGLxkPRAa27uNGxWFZWHHQU7SRQ6irRZspFSBQDzSmcGUchcQm+g/Ns9p/LTc0fFOUarZbuedvkvEN/o69L2PvVD1m48vZTYHmuks72JClR4RYKNjB2MZYctFv/HlCOmoa5S35wDFNAidJ/PIyaCUQ7Lo/OI7yHVt6SpfNZaGtZpEz7BudvjX8PuRnRhsaz5qkRsO9Bd3PIAd6GT80W+07Hq0xhhae8/sa1P6oseQNjo+0Z5Lc/rE+42N4/5aQhWcfi8IGF5ImwirbTVtZww+FirMCCadtc2+JGUWarSLabqz7i/CEwxEAh1M65pKCaGJ2fva4FdQ+JfEgGZtM0f6tf1X3H/mWpO8hgzstUykwjhcpKWRGmoMOmticeVR2mx56Zeg5oC78aZfjlenM+Otz/+wzFz6URBTcFqMDGENqUk/UXj+eX4cEX385EwmOV8hJn3Fs13aokPwn4ihjnfQGX8tXC7gUKMfMtupq4DOqoy0W/uF+PjHN7x3tQgEu6KnRwjGHNaAsTUoT7/f3cuGEdxl+TIqthm0X/UoTo6knc39/cZScWHeU7asy33mmNkyM5oI1stGxJos5NT0PuLc402lzbhvgorv3IEkjhAP5rUDj36RWSyleqy/2zuORfBPkSP9GatEVO6/efYhbilstyT3/aeJsgARjTVTTfJK6blnFxYbuSYfZLmUXk1QuQx9muI7gweN06qapa1A3Wlo/vK/bJr65IXKqCMrBomri6/Y7ZDFkejVu7BDenNiUb2oGBO/xuCxoPkripVh9WkaqzELExzZgkUdmvtSapOuS1cSyJbAiFsd7KwuY/uYYPPqHiQO4u02n9RgohFoRz2+pQUKPb92iy7D6PSjlG4u5WY2jYyJxGLsCdXPNrF00hYRG/6784rnMEwmz3Mtdd2xsAhlPnHOe3Zi2Cmf91Lm04PXteahSTtinIQ3+D+Xf6AMxb1qMRolI+ehzA9DwTPVMkiNUoW+4nVbqKs5gckiwBOsVglIK16GD0yB+CucVL69/Gw7THI64n72FWVmEUwXiIxg+aLnHNdIMqYSnfUOYHQnr6loWF3DDjG1Jd+zt+T6wydjCoj7b69t99NkA4iytcE69kFuWIL138Fr0+bszf748+2XeLFruk4HVQ1tm+VUrY0qj9Uy4pVH1nU6H9gXHZD7MQ0QBtm+i0/7k1n/AIz7GiH+yHQvJml7H sam@argon PQ 2027"
        ];
      };
      shell = pkgs.zsh;
    };

    groups.i2c = {};
  };

  programs = {
    zsh = {
      enable = true;
    };

    _1password.enable = true;

    git = {
      enable = true;
    };
  };

  nix.settings.trusted-users = [
    "root"
    "sam"
  ];

  # Build a home-manager config for me
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.sam.imports =
      (pkgs.callPackage ../../home.nix {
        inherit inputs;
        inherit (pkgs) system overlays;
      }).modules
      ++ [(../../home/machine + "/sam@${config.networking.hostName}")];
  };
}
