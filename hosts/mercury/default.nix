{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../lib/disko/simple-disk.nix
  ];

  # set to your target disk (run `lsblk` on the target to find it)
  _module.args.disk = "/dev/sda";

  pillar = {
    hardware.thinkpad-T480s.enable = true;
    profiles = {
      laptop.enable = true;
      desktop.enable = true;
    };
    services = {
      # disabled for now to stop machines from rebuilding the world while 26.11 gets sorted
      # rf.enable = true;
      # ctf.enable = true;
      gaming.enable = true;
      gaming.steam = true;
      gaming.openttd = true;
      gnome.extensions.listOfExtensions = (with pkgs.gnomeExtensions; [
        just-perfection
        panel-date-format
        auto-move-windows
        user-themes
        caffeine
      ]);
    };
  };

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 5;

  system.stateVersion = "26.05";
}
