{ pkgs, ... }:

{
  programs.helix = {
    enable = true;

    settings = {
      editor = {
        scrolloff = 10;
        line-number = "relative";
        cursorline = true;
        bufferline = "multiple";
        auto-format = true;

        end-of-line-diagnostics = "hint";
        inline-diagnostics = {
          cursor-line = "warning";
          other-lines = "error";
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
        };
        select = {
          "{" = "goto_prev_paragraph";
          "}" = "goto_next_paragraph";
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
}
