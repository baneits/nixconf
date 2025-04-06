{
  config,
  lib,
  pkgs,
  ...
}: let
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
    settings.default_session.command = "${pkgs.greetd.greetd}/bin/agreety --cmd ${pkgs.hyprland}/bin/Hyprland";
    #settings.default_session.command = hypr-conf (lib.getExe config.programs.regreet.package);
  };

  environment.etc."greetd/environments".text = ''
    Hyprland
  '';
}
