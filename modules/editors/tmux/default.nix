{ config, lib, pkgs, ... }:

let
  cfg = config.pillar.services.tmux;
  plugins = import ./plugins.nix { inherit pkgs; };
in
{
  options.pillar.services.tmux = {
    enable = lib.mkEnableOption "Enable tmux and plugins system wide.";
  };

  config = lib.mkIf cfg.enable {
    programs.tmux = {
      enable = true;
      plugins = plugins;
      newSession = true;
      # maybe do this in the future but the symlinking makes it easy for now
      # extraConfig = builtins.readFile ./tmux.conf;
    };

    environment.systemPackages = (with pkgs; [
      xclip # clipboard functionality
      acpi # battery %
    ]);
  };
}

