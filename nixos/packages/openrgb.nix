{ pkgs, ... }:

{
    services.hardware.openrgb = {
        enable = true;
        startupProfile = "Blue";
    };
}
