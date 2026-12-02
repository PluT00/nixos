{ pkgs, ... }:

{
  fonts.fontconfig.enable = true;

  home.file.".local/share/fonts/The Last Shuriken.ttf".source = ../../assets/fonts/TheLastShuriken.ttf;

  gtk = {
    enable = true;
  };

  home.pointerCursor = {
    enable = true;

    package = pkgs.catppuccin-cursors.mochaDark;
    name = "catppuccin-mocha-dark-cursors";
    size = 24;

    gtk.enable = true;
    x11.enable = true;
  };
}
