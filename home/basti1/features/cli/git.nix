{
  pkgs,
  ...
}: {
  
  programs.git = {
    enable = true;
    
    aliases = {
      st = "status";
      lg = "log --oneline --graph --all";
    };
    
    userName = "Baneits";
    userEmail = "bastien.d09@laposte.net";
  };
}
