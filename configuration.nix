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
    ];

    # Use the systemd-boot EFI boot loader.
    boot.loader = {
        efi.canTouchEfiVariables = true;
        timeout = 20;

        systemd-boot = {
            enable = true;

            configurationLimit = 5;

            windows = {
                "11" = {
                    title = "Windows 11";
                    efiDeviceHandle = "HD0b";
                    sortKey = "z_windows";
                };
            };
        };
    };

    networking.hostName = "nixos"; # Define your hostname.

    # Configure network connections interactively with nmcli or nmtui.
    networking.networkmanager = {
        enable = true;
        plugins = with pkgs; [
            networkmanager-openvpn
        ];
    };
    hardware.bluetooth.enable = true;
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;

    # Set your time zone.
    time.timeZone = "Europe/Moscow";

    # Configure network proxy if necessary
    # networking.proxy.default = "http://user:password@proxy:port/";
    # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

    # Select internationalisation properties.
    i18n.defaultLocale = "en_US.UTF-8";
    # console = {
    #     font = "Lat2-Terminus16";
    #     keyMap = "us";
    #     useXkbConfig = true; # use xkb.options in tty.
    # };

    # Enable the X11 windowing system.
    services.xserver.enable = true;

    nixpkgs.config.allowUnfree = true;
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
    };

    hardware.graphics = {
        enable = true;
        enable32Bit = true;
    };

    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
        modesetting.enable = true;

        powerManagement.enable = false;

        powerManagement.finegrained = false;

        open = true;

        nvidiaSettings = true;

        package = config.boot.kernelPackages.nvidiaPackages.bleeding_edge;
    };

    # Configure keymap in X11
    # services.xserver.xkb.layout = "us";
    # services.xserver.xkb.options = "eurosign:e,caps:escape";

    # Enable CUPS to print documents.
    # services.printing.enable = true;

    # Enable sound.
    # services.pulseaudio.enable = true;
    # OR
    services.pipewire = {
        enable = true;
        pulse.enable = true;
    };

    # Enable touchpad support (enabled default in most desktopManager).
    # services.libinput.enable = true;

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.plut00 = {
        isNormalUser = true;
        extraGroups = [
            "wheel"
            "networkmanager"
            "input"
        ]; # Enable ‘sudo’ for the user.
        packages = with pkgs; [
            tree
        ];
    };

    # programs.firefox.enable = true;

    programs.nix-ld.enable = true;
    programs.git.enable = true;
    programs.nh.enable = true;
    security.polkit.enable = true;

    fonts.fontDir.enable = true;
    fonts.packages = with pkgs; [
        nerd-fonts.hasklug
        nerd-fonts.jetbrains-mono
    ];

    # List packages installed in system profile.
    # You can use https://search.nixos.org/ to find more packages (and options).
    environment.systemPackages = with pkgs; [
        neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
        wget
        chromium
        kitty
        wl-clipboard
        imagemagick
        catppuccin-cursors.mochaDark
        zenity

        gst_all_1.gstreamer
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
        gst_all_1.gst-plugins-bad
        gst_all_1.gst-plugins-ugly
    ];

    services.hardware.openrgb = {
        enable = true;
        startupProfile = "Blue";
    };

    programs.steam = {
        enable = true;

        extraCompatPackages = [
            pkgs.proton-ge-bin
        ];
    };

    programs.chromium = {
        enable = true;
    };

    programs.hyprland = {
        enable = true;
        withUWSM = true;
    };

    xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

        # Explicitly route file chooser dialogs to GTK
        config = {
            common = {
                default = [ "gtk" ];
                "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
            };
        };
    };

    environment.sessionVariables = {
        NIXOS_OZONE_WL = "1";
        XCURSOR_THEME = "catppuccin-mocha-dark-cursors";
        XCURSOR_SIZE = "24";
    };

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

    services.udev.packages = [
        (pkgs.writeTextFile {
            name = "web-device-udev-rules";

            destination = "/etc/udev/rules.d/70-web-devices.rules";

            text = ''
                # -------- Epomaker G84 HE --------
                SUBSYSTEM=="usb", ATTR{idVendor}=="3151", ATTR{idProduct}=="5030", MODE="0660", TAG+="uaccess"
                KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5030", MODE="0660", TAG+="uaccess"

                # -------- Lamzu Maya X Dongle --------
                SUBSYSTEM=="usb", ATTR{idVendor}=="373e", ATTR{idProduct}=="001e", MODE="0660", TAG+="uaccess"
                KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373e", ATTRS{idProduct}=="001e", MODE="0660", TAG+="uaccess"

                # -------- Lamzu Maya X --------
                SUBSYSTEM=="usb", ATTR{idVendor}=="373e", ATTR{idProduct}=="001e", MODE="0660", TAG+="uaccess"
                KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373e", ATTRS{idProduct}=="001c", MODE="0660", TAG+="uaccess"
            '';
        })
    ];

    services.gnome.gnome-keyring.enable = true;

    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #     enable = true;
    #     enableSSHSupport = true;
    # };

    # List services that you want to enable:

    # Enable the OpenSSH daemon.
    services.openssh.enable = true;

    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
    # Or disable the firewall altogether.
    # networking.firewall.enable = false;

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
