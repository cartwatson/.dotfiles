{ config, lib, pkgs, ... }:

let
  cfg = config.pillar.profiles.defcon;
in
{
  options.pillar.profiles.defcon = {
    enable = lib.mkEnableOption "defcon config.";
  };

  config = lib.mkIf cfg.enable {
    nixVegas.dcWifi.enable = cfg.enable;

    pillar.services = {
      # NOTE: issues with these when 26.11 came out
      rf.enable = true;
      ctf.enable = true;
    };
  };
}
