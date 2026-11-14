{ pkgs, ... }:

{
    programs.walker = {
        enable = true;
        runAsService = true;

        config = {
            keybinds = {
                next = [ "Tab" ];
                previous = [ "shift ISO_Left_Tab" ];
            };
        };
    };
}
