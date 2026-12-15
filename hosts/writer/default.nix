{ inputs, lib, pkgs, ... }:

let
  libreoffice = pkgs.libreoffice.override {
    unwrapped = pkgs.libreoffice.unwrapped.override {
      langs = [ "en-US" "nb" ];
    };
  };
in

{
  imports = [
    inputs.disko.nixosModules.disko
    inputs.home-manager.nixosModules.home-manager
    ./disko.nix
    ../../modules/bluetooth.nix
    ../../modules/common.nix
    ../../modules/garbage-collect.nix
    ../../modules/desktop-plasma6.nix
    ../../modules/impermanence-persistence.nix
    ../../modules/impermanence-root.nix
    ../../modules/locale.nix
    ../../modules/mikr.nix
    ../../modules/physical.nix
    ../../modules/pipewire.nix
    ../../modules/ssh.nix
    ../../modules/sudo.nix
    ../../modules/unfree.nix
  ];

  networking.hostName = "writer";
  networking.networkmanager.enable = true;

  users.users.writer = {
    isNormalUser = true;
    description = "Writer";
    extraGroups = [ "networkmanager" "video" ];
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.users.writer = import ./home.nix;

  # The shared locale module keeps other hosts' existing language settings.
  i18n.defaultLocale = lib.mkForce "nb_NO.UTF-8";

  environment.systemPackages = [
    libreoffice
    pkgs.hunspellDicts.nb_NO
    pkgs.openttd
    pkgs.supertux
    pkgs.veloren
  ];

  # ThinkPad X260 hardware: Intel Skylake, SATA SSD, Intel 8260 Wi-Fi.
  boot.initrd.availableKernelModules = [
    "ahci"
    "ehci_pci"
    "sd_mod"
    "uhci_hcd"
    "usb_storage"
    "usbhid"
    "xhci_pci"
  ];
  boot.kernelModules = [ "kvm-intel" "iwlwifi" ];
  hardware.cpu.intel.updateMicrocode = true;

  # Automatically log in to the passwordless writer account.
  services.displayManager.autoLogin.user = lib.mkForce "writer";

  # Basic laptop power support.
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 3;
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.11";
}
