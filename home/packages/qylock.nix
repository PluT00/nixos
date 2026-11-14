{ pkgs, ... }:

{
    home.packages = [
        (pkgs.writeShellScriptBin "qylock-lock-fixed" ''
            export QT_PLUGIN_PATH="${pkgs.qt6.qtmultimedia}/lib/qt-6/plugins"
            exec qylock-lock "$@"
        '')
    ];
}
