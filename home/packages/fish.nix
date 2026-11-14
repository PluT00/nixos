{ pkgs, ... }:

{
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
}
