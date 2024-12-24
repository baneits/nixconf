{
  pkgs,
  ...
}: {
  programs.swaylock = {
    # Make sure security.pam.services.swaylock = {}; is added to your configuration
    # This line is currently in the user file
    enable = true;
    package = pkgs.swaylock-effects;
  };
}
