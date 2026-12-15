{ config, pkgs, inputs, lib, ... }:

{
  # Shared persistent state, independent of the root filesystem strategy.
  imports = [ inputs.impermanence.nixosModules.impermanence ];

  # Yololol
  users.users.root.initialPassword = "hunter2";

  environment.persistence."/nix/persist" = {
    hideMounts = true;
    directories = [
      "/etc/NetworkManager/system-connections"
      "/etc/nixos"
      "/opt"
      "/var/log"
      "/var/lib/acme"
      "/var/cache/fontconfig"
      "/var/lib/bluetooth"
      "/var/lib/dnsmasq"
      "/var/lib/flatpak"
      "/var/lib/fwupd"
      "/var/lib/nixos"
      "/var/lib/tailscale"
    ] ++ lib.optionals config.services.adguardhome.enable [
      {
        directory = "/var/lib/private/AdGuardHome";
        mode = "0700";
      }
    ];
    files = [
      "/etc/machine-id"
      "/etc/ssh/ssh_host_rsa_key"
      "/etc/ssh/ssh_host_rsa_key.pub"
      "/etc/ssh/ssh_host_ed25519_key"
      "/etc/ssh/ssh_host_ed25519_key.pub"
    ];
  };
}
