{
  description = "Linux (and MacOS?) home configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    neovim = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };
  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      neovim,
      fenix,
    }:
    let
      inherit (nixpkgs) lib;
      systems = [
        "aarch64-linux"
        "x86_64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];

      forEachSystem =
        fn:
        lib.genAttrs systems (
          system: fn system nixpkgs.legacyPackages.${system} nixpkgs-unstable.legacyPackages.${system}
        );
    in
    {
      packages = forEachSystem (
        system: stable_pkgs: pkgs:
        let
          common_pkgs = [
            #LSP-esques
            pkgs.tailwindcss-language-server
            pkgs.gopls
            pkgs.bash-language-server
            pkgs.shellcheck
            pkgs.vscode-langservers-extracted
            pkgs.yaml-language-server
            pkgs.lua-language-server
            pkgs.stylua
            pkgs.taplo
            pkgs.uv
            pkgs.ty
            pkgs.ruff
            pkgs.tsgolint
            pkgs.nixd
            pkgs.nixfmt
            pkgs.tofu-ls
            pkgs.oxfmt
            pkgs.oxlint
            pkgs.clang-tools
            # Languages
            pkgs.go
            pkgs.pnpm
            pkgs.nodejs
            (fenix.packages.${system}.stable.withComponents [
              "cargo"
              "clippy"
              "rust-analyzer"
              "rust-src"
              "rustc"
              "rustfmt"
            ])
            # Tools
            pkgs.sccache
            pkgs.mise
            pkgs.gnupg
            pkgs.pass-nodmenu
            pkgs.wget2
            pkgs.unzip
            pkgs.pgcli
            pkgs.opencode
            # neovim.packages.${system}.default
            pkgs.neovim
            pkgs.helix
            pkgs.tree-sitter
            pkgs.gh
            pkgs.bat
            pkgs.bat-extras.core
            pkgs.eza
            pkgs.fd
            pkgs.ripgrep
            pkgs.fzf
            pkgs.jq
            pkgs.zoxide
            pkgs.lazygit
            pkgs.delta
            pkgs.direnv
            pkgs.nix-direnv
            pkgs.tmux
            pkgs.ijq
            pkgs.ncdu
            pkgs.pkgconf
            pkgs.podman
            pkgs.podman-compose
            pkgs.postgresql
            pkgs.lazysql
            pkgs.csvlens
            pkgs.pi-coding-agent
          ];

          linux_pkgs = [
            pkgs.kdiff3
            pkgs.copyq
            pkgs.maim
            pkgs.sshfs
            pkgs.calibre
            pkgs.variety
            pkgs.gammastep
            pkgs.rclone
            pkgs.legcord
            pkgs.waybar
            pkgs.sway
            pkgs.gf
          ];
        in
        {
          default = pkgs.buildEnv {
            name = "adisuper";
            paths = common_pkgs ++ (if pkgs.stdenv.hostPlatform.isLinux then linux_pkgs else [ ]);
          };
        }
      );
    };
}
