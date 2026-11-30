{ pkgs, ... }:

{
  home.packages = with pkgs; [
    gcc
    tree-sitter
    gnumake

    # Markdown
    pandoc

    # PlantUML
    jdk
    plantuml
    graphviz

    # Shell / Fish
    shellcheck
    shfmt
    bash-language-server

    # Nix
    nil
    nixfmt
    statix
    deadnix

    # Lua
    lua
    lua-language-server
    stylua

    # Go
    go
    gopls
    gotools
    golangci-lint
    golangci-lint-langserver
    delve
    gomodifytags
    gotests
    gore

    # Python
    (python3.withPackages (
      ps: with ps; [
        pytest
      ]
    ))
    basedpyright
    ruff
    black
    pipenv

    # JavaScript / TypeScript
    nodejs
    typescript
    typescript-language-server
    eslint
    prettier

    vscode-langservers-extracted

    yaml-language-server
    taplo
    graphql-language-service-cli
  ];
}
