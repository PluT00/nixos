{ config, pkgs, ... }:

{
  programs.walker = {
    enable = true;
    runAsService = true;

    config = {
      keybinds = {
        next = [ "Tab" ];
        previous = [ "shift ISO_Left_Tab" ];
      };
    };
  };

  home.activation.restartElephant = config.lib.dag.entryAfter [ "reloadSystemd" ] ''
    run ${pkgs.systemd}/bin/systemctl --user try-restart elephant.service
  '';
}
