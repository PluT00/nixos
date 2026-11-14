{ pkgs, ... }:

{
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
}
