{
  config,
  lib,
  pkgs,
  ...
}: let
  homeCfgs = config.home-manager.users;
  hypr-conf = command: "${lib.getExe pkgs.hyprland} --config ${pkgs.writeText "hypland-greet.conf" ''
    exec-once = ${command}; hyprctl dispatch exit
    misc {
      disable_hyprland_logo = true
      disable_splash_rendering = true
    }
    input {
        kb_layout = fr
        numlock_by_default = true
    }
  ''}";
in {
  users.extraUsers.greeter = {
    # For caching and such
    home = "/tmp/greeter-home";
    createHome = true;
  };

  #programs.regreet = {
  #  enable = true;
  #};

  services.greetd = {
    enable = true;
    settings = rec {
      initial_session = {
        command = "${pkgs.hyprland}/bin/Hyprland";
        # command = "${pkgs.greetd.greetd}/bin/agreety --cmd ${pkgs.hyprland}/bin/Hyprland";
        # user = "basti1";
      };
      default_session = initial_session;
    };
  };

  environment.etc."greetd/environments".text = ''
    Hyprland
  '';
}
