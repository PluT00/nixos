{ config, pkgs, ... }:

{
    imports = [
        ./home/security.nix
        ./home/styling.nix

        ./home/packages/dropbox.nix
        ./home/packages/fish.nix
        ./home/packages/git.nix
        ./home/packages/keepassxc.nix
        ./home/packages/kitty.nix
        ./home/packages/lazygit.nix
        ./home/packages/noctalia.nix
        ./home/packages/qylock.nix
        ./home/packages/walker.nix
        ./home/packages/yazi.nix
        ./home/packages/zoxide.nix
    ];

    home.username = "plut00";
    home.homeDirectory = "/home/plut00";

    home.stateVersion = "26.05";

    home.packages = with pkgs; [
        fastfetch
        btop
        lsd
        bat
        ffmpeg
        p7zip
        jq
        poppler
        fd
        fzf
        resvg
        ripgrep
        fetch

        gcr_3

        mpvpaper

        telegram-desktop
        teamspeak6-client
        vlc
    ];

    programs.home-manager.enable = true;
}
