{ pkgs, ... }:

{
  imports = [
    ../../users

    ./bootloader.nix
    ./display_manager.nix
    ./env.nix
    ./garbage_collector.nix
    ./graphics.nix
    ./localization.nix
    ./networking.nix
    ./power_management.nix
    ./security.nix
    ./sound.nix
    ./styling.nix
    ./udev.nix

    ./packages/git.nix
    ./packages/hyprland.nix
    ./packages/openrgb.nix
    ./packages/steam.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    neovim
    wget
    chromium
    kitty
    wl-clipboard
    imagemagick
    catppuccin-cursors.mochaDark
    zenity
    unzip
    zip

    # For qylock bg player
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
  ];

}
