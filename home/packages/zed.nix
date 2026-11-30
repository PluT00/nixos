{ pkgs, ... }:

{
  programs.zed-editor = {
    enable = true;

    mutableUserSettings = false;

    extensions = [
      "nix"
      "toml"
      "lua"
      "fish"
      "basher"
      "html"
      "dockerfile"
      "graphql"
      "plantuml"
    ];

    userSettings = {
      base_keymap = "Zed";
      vim_mode = true;

      vim = {
        default_mode = "normal";
        use_system_clipboard = "on_yank";
        toggle_relative_line_numbers = true;
      };

      cursor_blink = false;
      vertical_scroll_margin = 5;

      load_direnv = "shell_hook";

      telemetry = {
        diagnostics = false;
        metrics = false;
      };

      project_panel = {
        dock = "left";
      };

      git_panel = {
        dock = "left";
      };

      terminal = {
        dock = "bottom";
        working_directory = "current_project_directory";
      };

      agent = {
        dock = "right";
      };

      bottom_dock_layout = "left_aligned";

      languages = {
        Nix = {
          language_servers = [
            "nil"
            "!nixd"
          ];

          formatter.external = {
            command = "nixfmt";
            arguments = [ ];
          };
        };

        Lua = {
          formatter.external = {
            command = "stylua";
            arguments = [ "-" ];
          };
        };

        Python = {
          formatter.external = {
            command = "black";
            arguments = [
              "--stdin-filename"
              "{buffer_path}"
              "-"
            ];
          };
        };
      };
    };
  };
}
