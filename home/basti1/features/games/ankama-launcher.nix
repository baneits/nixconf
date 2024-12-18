{
  config,
  lib,
  pkgs,
  ...
}: {
  # To play Dofus
  options.games.ankama.enable = lib.mkEnableOption "enables ankama launcher";

  config = lib.mkIf config.games.ankama.enable {
    home.packages = [pkgs.ankama-launcher];
  
  
    # Uncomment when impermanence is added
    # home.persistence = {
    #   "/persist/${config.home.homeDirectory}".directories = [".local/share/AnkamaLauncher"];
    # };
  };
}
