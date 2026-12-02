{ pkgs, ... }:

{
  imports = [
    ../../modules/home/security.nix
    ../../modules/home/styling.nix

    ../../modules/home/packages/dropbox.nix
    ../../modules/home/packages/fish.nix
    ../../modules/home/packages/git.nix
    ../../modules/home/packages/helix.nix
    ../../modules/home/packages/hyprland.nix
    ../../modules/home/packages/keepassxc.nix
    ../../modules/home/packages/kitty.nix
    ../../modules/home/packages/lazygit.nix
    ../../modules/home/packages/neovim.nix
    ../../modules/home/packages/noctalia.nix
    ../../modules/home/packages/obsidian.nix
    ../../modules/home/packages/qylock.nix
    ../../modules/home/packages/walker.nix
    ../../modules/home/packages/yazi.nix
    ../../modules/home/packages/zed.nix
    ../../modules/home/packages/zoxide.nix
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

    nmap

    gcr_3

    mpvpaper

    telegram-desktop
    teamspeak6-client
    vlc
    prismlauncher
  ];

  programs.home-manager.enable = true;
}
