{
  config,
  lib,
  pkgs,
  ...
}: let
  swaylock = "${config.programs.swaylock.package}/bin/swaylock";

  lockTime = 4 * 60; # TODO : configurable locktime. desktop(10 min)/laptop(4 min)

in {
  services.swayidle = {
    enable = true;
    # Lock screen
    timeouts = [
      {
        timeout = lockTime;
        command = "${swaylock} --daemonize --grace 15 --grace-no-mouse";
      }
    ];

  };
}
