{
  description = "my neovim configuration";

  inputs.nixpkgs.url = "nixpkgs/nixos-unstable";

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      lib = pkgs.lib;

      # Editor-only tools (LSPs, formatters, linters) go here, not in the system profile.
      tools = with pkgs; [
        # Nix
        nixd
        nixfmt

        # Rust
        cargo
        rustc
        rust-analyzer
        rustfmt
        clippy

        # JS/TS
        vtsls
        prettier
        eslint

        # Python
        basedpyright
        ruff

        # Bash
        bash-language-server
        shfmt
        shellcheck

        # Lua
        lua-language-server
        stylua

        # Markdown
        marksman

        # Clipboard
        wl-clipboard

        # Treesitter
        tree-sitter
        gcc
      ];

      neovim = pkgs.neovim.override {
        wrapperArgs = [
          "--prefix"
          "PATH"
          ":"
          (lib.makeBinPath tools)
        ];
      };
    in
    {
      packages.x86_64-linux = {
        default = neovim;
        inherit neovim;
      };

      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = tools ++ [ neovim ];
      };

      homeManagerModules.default =
        {
          config,
          lib,
          ...
        }:
        let
          cfg = config.nvimcfg;
        in
        {
          options.nvimcfg = {
            enable = lib.mkEnableOption "nvimcfg neovim configuration";
          };

          config = lib.mkIf cfg.enable {
            home.packages = [ neovim ];
            xdg.configFile."nvim".source = self;

            xdg.desktopEntries."org.neovim.nvim" = {
              name = "Neovim";
              genericName = "Text Editor";
              exec = "nvim %F";
              terminal = true;
              icon = "nvim";
              categories = [
                "Utility"
                "TextEditor"
                "Development"
                "ConsoleOnly"
              ];
            };
          };
        };
    };
}
