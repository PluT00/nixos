{ pkgs, ... }:

{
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
}
