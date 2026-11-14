{ pkgs, ... }:

{
    services.displayManager.sddm = {
        enable = true;
        wayland.enable = false;

        settings = {
            Theme = {
                CursorTheme = "catppuccin-mocha-dark-cursors";
                CursorSize = 24;
            };
        };


        setupScript = ''
            ${pkgs.xrdb}/bin/xrdb -merge - <<EOF
            Xcursor.theme: catppuccin-mocha-dark-cursors
            Xcursor.size: 24
            EOF

            ${pkgs.xrandr}/bin/xrandr \
                --output DP-2 \
                --mode 2560x1440 \
                --rate 279.96
        '';
    };

    services.libinput = {
        enable = true;

        mouse = {
            accelProfile = "flat";
            accelSpeed = "-0.5";
        };
    };

    programs.qylock = {
        enable = true;
        theme = "sword";
    };
}
