{ pkgs, lib, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ../../modules/nixos
  ];

  networking.hostName = "nixos";

  system.stateVersion = "26.05";
}
