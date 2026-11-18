{ pkgs, ... }:

{
  programs.helix = {
    enable = true;
    package = pkgs.steelix;

    settings = {
      editor = {
        scrolloff = 10;
        line-number = "relative";
        cursorline = true;
        bufferline = "multiple";
        auto-format = true;
        default-yank-register = "+";

        end-of-line-diagnostics = "hint";
        inline-diagnostics = {
          cursor-line = "warning";
          other-lines = "error";
        };

        indent-guides = {
          render = true;
          character = "┊";
          skip-levels = 0;
        };

        statusline = {
          left = [
            "mode"
            "spinner"
            "diagnostics"
            "file-encoding"
            "file-type"
          ];
          center = [
            "file-name"
            "read-only-indicator"
            "file-modification-indicator"
          ];
          right = [
            "selections"
            "register"
            "position"
            "position-percentage"
          ];
        };
      };

      keys = {
        normal = {
          "{" = "goto_prev_paragraph";
          "}" = "goto_next_paragraph";
          "H" = "goto_previous_buffer";
          "L" = "goto_next_buffer";
          C-h = "jump_view_left";
          C-j = "jump_view_down";
          C-k = "jump_view_up";
          C-l = "jump_view_right";

          space = {
            g = {
              m = "changed_file_picker";
              b = ":echo %sh{git blame -L %{cursor_line},+1 %{buffer_name}}";
            };
          };
        };
        select = {
          "{" = "goto_prev_paragraph";
          "}" = "goto_next_paragraph";
          C-h = "jump_view_left";
          C-j = "jump_view_down";
          C-k = "jump_view_up";
          C-l = "jump_view_right";
        };
      };
    };

    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
        }
      ];
    };
  };

  home.packages = with pkgs; [
    steel
    rustup
  ];
}
