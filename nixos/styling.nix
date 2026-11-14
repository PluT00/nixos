{ pkgs, ... }:

{
    fonts.fontDir.enable = true;
    fonts.packages = with pkgs; [
        nerd-fonts.hasklug
        nerd-fonts.jetbrains-mono
    ];
}
