{ 
  pkgs,
 ...
}: let 
  tex = (pkgs.texlive.combine {
    inherit (pkgs.texlive) scheme-medium;
  });
in {
  home.packages = with pkgs; [
    tex
  ];
}
