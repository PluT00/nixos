{ pkgs, ... }:

{
    security.polkit.enable = true;
    services.gnome.gnome-keyring.enable = true;
    services.openssh.enable = true;
}
