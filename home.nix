{ config, pkgs, ... }:

{
    imports = [
        ./home/qylock.nix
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

    fonts.fontconfig.enable = true;

    home.file.".local/share/fonts/The Last Shuriken.ttf".source = ./fonts/TheLastShuriken.ttf;

    home.pointerCursor = {
        enable = true;

        package = pkgs.catppuccin-cursors.mochaDark;
        name = "catppuccin-mocha-dark-cursors";
        size = 24;

        gtk.enable = true;
        x11.enable = true;
    };

    programs.fish = {
        enable = true;

        interactiveShellInit = ''
            set -gx EDITOR nvim

            function fish_greeting
                echo \n
                fastfetch
            end
        '';

        shellAliases = {
            ls="lsd";
            l="lsd -l";
            la="lsd -a";
            ll="lsd -la";
            lt="lsd --tree";
            cat="bat";

            ssh_bel="ssh root@189.74.124.213";
            ssh_dev="ssh root@92.51.44.130";
        };

        shellAbbrs = {
            nosr = "sudo nixos-rebuild switch --flake /home/plut00/nixos/";
            nfu = "sudo nix flake update nixpkgs --flake /home/plut00/nixos/";
        };

        plugins = [
            {
                name = "tide";
                src = pkgs.fishPlugins.tide.src;
            }
        ];
    };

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

    programs.yazi = {
        enable = true;
        enableFishIntegration = true;
    };

    programs.zoxide = {
        enable = true;
        enableFishIntegration = true;
    };

    programs.git = {
        enable = true;
        settings = {
            user = {
                name = "PluT00";
                email = "314lut00@gmail.com";
            };
        };
    };

    catppuccin = {
        enable = true;
        autoEnable = true;
        flavor = "mocha";
        accent = "lavender";
    };

    programs.lazygit = {
        enable = true;
        settings = {
            os.editPreset = "nvim";
        };
    };
    catppuccin.lazygit.enable = true;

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

    programs.noctalia = {
        enable = true;
    };

    services.dropbox = {
        enable = true;
    };

    programs.keepassxc = {
        enable = true;
    };

    services.hyprpolkitagent.enable = true;

    services.gnome-keyring.enable = true;

    programs.home-manager.enable = true;
}
