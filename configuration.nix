# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
    config,
    lib,
    pkgs,
    ...
}:

{
    imports = [
        # Include the results of the hardware scan.
        ./hardware-configuration.nix

        ./nixos/bootloader.nix
        ./nixos/display_manager.nix
        ./nixos/env.nix
        ./nixos/garbage_collector.nix
        ./nixos/graphics.nix
        ./nixos/localization.nix
        ./nixos/networking.nix
        ./nixos/power_management.nix
        ./nixos/security.nix
        ./nixos/sound.nix
        ./nixos/styling.nix
        ./nixos/udev.nix
        ./nixos/users.nix

        ./nixos/packages/chromium.nix
        ./nixos/packages/git.nix
        ./nixos/packages/hyprland.nix
        ./nixos/packages/openrgb.nix
        ./nixos/packages/steam.nix
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];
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

        # For qylock bg player
        gst_all_1.gstreamer
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
        gst_all_1.gst-plugins-bad
        gst_all_1.gst-plugins-ugly
    ];

    # Copy the NixOS configuration file and link it from the resulting system
    # (/run/current-system/configuration.nix). This is useful in case you
    # accidentally delete configuration.nix.
    # system.copySystemConfiguration = true;

    # This option defines the first version of NixOS you have installed on this particular machine,
    # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
    #
    # Most users should NEVER change this value after the initial install, for any reason,
    # even if you've upgraded your system to a new NixOS release.
    #
    # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
    # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
    # to actually do that.
    #
    # This value being lower than the current NixOS release does NOT mean your system is
    # out of date, out of support, or vulnerable.
    #
    # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
    # and migrated your data accordingly.
    #
    # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
    system.stateVersion = "26.05"; # Did you read the comment?

}
