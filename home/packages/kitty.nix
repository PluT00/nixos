{ pkgs, ... }:

{
    programs.kitty = {
        enable = true;

        font = {
            name = "Hasklug Nerd Font";
            size = 12.0;
        };

        settings = {
            shell = "${pkgs.fish}/bin/fish";
            cursor_shape = "beam";
            cursor_trail = 1;
            background_opacity = 0.99;
            confirm_os_window_close = 0;
        };

        themeFile = "Catppuccin-Mocha";
    };
}
