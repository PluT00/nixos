{ pkgs, ... }:

{
    programs.git = {
        enable = true;
        settings = {
            user = {
                name = "PluT00";
                email = "314lut00@gmail.com";
            };
        };
    };
}
