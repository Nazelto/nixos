{pkgs,...} : {
 programs.gnome-shell = {
   enable = true;
   extensions = [
     {
       id = "kimpanel@kde.org";
       package = pkgs.gnomeExtensions.kimpanel;
     }
   ];
 };
}
