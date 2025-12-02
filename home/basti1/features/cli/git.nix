{pkgs, ...}: {
  programs.git = {
    enable = true;
    settings = {
      aliases = {
        st = "status";
        lg = "log --oneline --graph --all";
      };
      user = {
        name = "Baneits";
        email = "bastien.d09@laposte.net";
      };
    };
  };
}
