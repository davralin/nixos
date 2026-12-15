{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    cryptsetup
    dmidecode
    smartmontools
    usbutils
  ];

  # Physical systems need device firmware, firmware updates, disk monitoring,
  # and thermal management.
  hardware.enableRedistributableFirmware = true;
  services.fwupd.enable = true;
  services.smartd.enable = true;
  services.thermald.enable = true;
}
