{ pkgs, ... }:

{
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
}
