{ pkgs, ... }:

{
  # Keep the existing Lua configuration as the source of truth.
  stylix.targets.hyprland = {
    enable = true;
  };

  home.packages = with pkgs; [
    brightnessctl
    playerctl
    wireplumber
  ];

  xdg.configFile."hypr" = {
    source = ../../../assets/hyprland;
    recursive = true;
  };
}
