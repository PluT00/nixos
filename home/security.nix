{ pkgs, ... }:

{
    services.hyprpolkitagent.enable = true;
    services.gnome-keyring.enable = true;
}
