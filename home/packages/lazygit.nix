{ pkgs, ... }:

{
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      line-numbers = true;
      side-by-side = true;
    };
  };

  programs.lazygit = {
    enable = true;
    settings = {
      os.editPreset = "helix";
      git = {
        diffRenderers = [
          {
            command = "delta --{{colorScheme}} --paging=never";
          }
        ];
      };
    };
  };

  catppuccin.lazygit = {
    enable = true;
    flavor = "mocha";
    accent = "blue";
  };
}
