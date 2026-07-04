{pkgs, ...}: {
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";
    settings = {
      mgr = {
        ratio = [1 4 3]; # default is [1 4 3]
        sort_by = "alphabetical";
        sort_dir_first = true;
      };
      input = {
        find_origin = "bottom-left";
        find_offset = [0 2 50 3];
      };
    };

    theme = {
      status = {
        separator_open = "█";
        separator_close = "█";
      };

      # input = {
      #   border = {fg = "black";};
      # };
    };
  };
}
