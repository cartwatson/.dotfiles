{ config, lib, pkgs, ... }:

let
  cfg = config.pillar.services;
  cfgDesktop = config.pillar.profiles.desktop;

  homedir = config.users.users.cwatson.home;
  basedir = "${homedir}/.dotfiles";
in
{
  options.pillar.users.cwatson = {
    enable = lib.mkEnableOption "Create user 'cwatson'";
  };

  config = lib.mkIf config.pillar.users.cwatson.enable {
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.cwatson = {
      isNormalUser = true;
      initialPassword = "changeme";
      description = "Carter Watson";
      extraGroups = [
        "wheel"
      ] ++ (lib.optional config.networking.networkmanager.enable "networkmanager");

      packages = (with pkgs; [
        caligula # ISO Burner
        speedtest-go
      ] ++ lib.lists.optionals cfgDesktop.enable [ # GUI apps
        element-desktop
        discord
        slack
        drawing # MS Paint alternative
        flameshot # TODO: find a way to deterministically config this
      ]);
    };

    # https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html
    systemd.tmpfiles.rules = [
      "L+ ${homedir}/.bashrc                      -   -       -      - ${basedir}/users/cwatson/bashrc.sh"
      "L+ ${homedir}/.bash_aliases                -   -       -      - ${basedir}/users/cwatson/aliases.sh"
      "L+ ${homedir}/.profile                     -   -       -      - ${basedir}/users/cwatson/profile.sh"
      "L+ ${homedir}/.gitconfig                   -   -       -      - ${basedir}/users/cwatson/gitconfig" # this file has hardcoded `~/.dotfiles` references
      "L+ ${homedir}/.vimrc                       -   -       -      - ${basedir}/users/cwatson/vimrc.vim"
      "f  ${homedir}/.hushlogin                   664 cwatson users"
    ]
    ++ lib.lists.optionals cfg.helix.enable [
      "d  ${homedir}/.config                      -   cwatson users"
      "d  ${homedir}/.config/helix                -   cwatson users"
      "L+ ${homedir}/.config/helix/config.toml    -   -       -      - ${basedir}/modules/editors/helix/config.toml"
      "L+ ${homedir}/.config/helix/ignore         -   -       -      - ${basedir}/modules/editors/helix/ignore"
      "L+ ${homedir}/.config/helix/languages.toml -   -       -      - ${basedir}/modules/editors/helix/languages.toml"
    ]
    ++ lib.lists.optionals cfg.tmux.enable [
      "L+ ${homedir}/.tmux.conf                   -   -       -      - ${basedir}/modules/editors/tmux/tmux.conf"
    ]
    ++ lib.lists.optionals cfgDesktop.enable [
      "d  ${homedir}/repos                        755 cwatson users"
      "d  ${homedir}/repos/testing-grounds        755 cwatson users"
    ]
    ++ lib.lists.optionals (cfgDesktop.enable && !cfgDesktop.personal) [
      # work machines
      # TODO: this will not work on a work machine because it doesn't take the user as an option
      # it's assuming that the work user will also be cwatson which is not likely
      "d  ${homedir}/work                         755 cwatson users"
      "d  ${homedir}/work/testing-grounds         755 cwatson users"
      "f  ${homedir}/.bashrc_machine.sh           664 cwatson users" # nothing imperitive on servers
      "f  ${homedir}/.bash_aliases_machine.sh     664 cwatson users" # nothing imperitive on servers
    ];
  };
}

