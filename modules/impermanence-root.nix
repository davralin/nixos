{ ... }:

{
  # Btrfs impermanent-root convention for new hosts:
  # Disko root partition label disk-main-root with @, @nix, @persist, @home, @tmp.
  fileSystems."/nix/persist".neededForBoot = true;

  boot.initrd.systemd.services.rollback = {
    description = "Rollback btrfs root subvolume";
    wantedBy = [ "initrd.target" ];
    after = [ "dev-disk-by\\x2dpartlabel-disk\\x2dmain\\x2droot.device" ];
    before = [ "sysroot.mount" ];
    unitConfig.DefaultDependencies = "no";
    serviceConfig.Type = "oneshot";
    script = ''
      mkdir -p /mnt
      mount -t btrfs -o subvol=/ /dev/disk/by-partlabel/disk-main-root /mnt

      btrfs subvolume delete --recursive /mnt/@ 2>/dev/null || true
      btrfs subvolume delete --recursive /mnt/@tmp 2>/dev/null || true

      btrfs subvolume create /mnt/@
      btrfs subvolume create /mnt/@tmp
      chmod 1777 /mnt/@tmp

      umount /mnt
    '';
  };
}
