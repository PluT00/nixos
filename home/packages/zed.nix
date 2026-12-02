{ ... }:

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
      "make"
      "proto"
      "git-firefly"
      "xml"
      "catppuccin"
      "catppuccin-icons"
    ];

    userSettings = {
      base_keymap = "Zed";
      vim_mode = true;

      vim = {
        default_mode = "normal";
        use_system_clipboard = "on_yank";
        toggle_relative_line_numbers = true;
      };

      which_key = {
        enabled = true;
        delay_ms = 200;
      };

      show_wrap_guides = true;
      wrap_guides = [ 80 120 ];
      soft_wrap = "none";

      cursor_blink = false;
      vertical_scroll_margin = 10;

      load_direnv = "shell_hook";

      telemetry = {
        diagnostics = false;
        metrics = false;
      };

      icon_theme = "Catppuccin Mocha";

      project_panel = {
        dock = "left";
        file_icons = true;
        git_status = true;
      };

      git_panel = {
        dock = "left";
      };

      terminal = {
        dock = "bottom";
        working_directory = "current_project_directory";

        shell = {
          program = "fish";
        };
      };

      restore_on_startup = "last_session";
      restore_on_file_reopen = true;

      default_open_behavior = "existing_window";
      cli_default_open_behavior = "existing_window";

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

    userKeymaps = [
      {
        context = "Editor && (showing_completions || showing_code_actions)";
        bindings = {
          "tab" = "editor::ContextMenuNext";
          "shift-tab" = "editor::ContextMenuPrevious";
        };
      }
    ];
  };
}
