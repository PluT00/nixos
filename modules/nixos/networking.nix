{ pkgs, ... }:

{
  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-openvpn
    ];
  };
  hardware.bluetooth.enable = true;
}
