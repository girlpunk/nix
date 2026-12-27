{pkgs, ...}:
{
  security = {
    pam = {
      makeHomeDir.umask = "077";

      services = {
        login.makeHomeDir = true;
        sshd.makeHomeDir = true;
      };
    };
  };

  services = {
    nscd = {
      enable = true;
      config = ''
        server-user nscd
        enable-cache hosts yes
        positive-time-to-live hosts 0
        negative-time-to-live hosts 0
        shared hosts yes
        enable-cache passwd no
        enable-cache group no
        enable-cache netgroup no
        enable-cache services no
      '';
    };

    sssd = {
      enable = true;
      config = ''
        [nss]
        filter_users = root
        filter_groups = root
        reconnection_retries = 3

        [sssd]
        config_file_version = 2
        reconnection_retries = 3
        domains = home.foxocube.xyz
        services = nss, pam, ssh

        [domain/home.foxocube.xyz]
        cache_credentials = True
        id_provider = ldap
        chpass_provider = ldap
        auth_provider = ldap
        access_provider = ldap
        ldap_uri = ldaps://10.0.5.102:636/

        ldap_schema = rfc2307bis
        ldap_search_base = DC=home,DC=foxocube,DC=xyz
        ldap_user_search_base = ou=users,DC=home,DC=foxocube,DC=xyz
        ldap_group_search_base = DC=home,DC=foxocube,DC=xyz

        ldap_user_object_class = user
        ldap_user_name = cn
        ldap_group_object_class = group
        ldap_group_name = cn

        default_shell = /run/current-system/sw/bin/zsh

        fallback_homedir = /home/%u@%d
        ldap_tls_reqcert = allow


        enumerate = True

        # Optionally, filter logins to only a specific group
        #ldap_access_order = filter
        #ldap_access_filter = (memberOf=cn=posix,ou=groups,$${cfg.base_dn})

      '';
    };
  };
}
