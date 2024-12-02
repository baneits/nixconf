{pkgs, ...}:
{
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };

  # GUI
  environment.systemPackages = [
    # If there is any proble when lanching dbeaver, run the following command unset DISPLAY
    pkgs.dbeaver-bin
  ];
}
