{
  pkgs,
  config,
  ...
}: {
  home.packages = [pkgs.prismlauncher];
  
  # Uncomment when impermanence is added
  # home.persistence = {
  #   "/persist/${config.home.homeDirectory}".directories = [".local/share/PrismLauncher"];
  # };
}
