{ pkgs, ... }:

{
    environment.sessionVariables = {
        NIXOS_OZONE_WL = "1";
        XCURSOR_THEME = "catppuccin-mocha-dark-cursors";
        XCURSOR_SIZE = "24";
    };
}
