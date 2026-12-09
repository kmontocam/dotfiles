{
  description = "kmontocam nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    # pinned nixpkgs for Neovim 0.11.6 (before 0.12.0 upgrade)
    nixpkgs-neovim.url = "github:NixOS/nixpkgs/d86da6ff1a3db2d1e667684c6f34c21896767b3e";
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew = {
      url = "github:zhaofengli-wip/nix-homebrew";
      # the langsmith tap uses manifest_sha256, added in homebrew 7.0.14.
      inputs.brew-src = {
        url = "github:Homebrew/brew/7.0.16";
        flake = false;
      };
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      nixpkgs-neovim,
      nix-homebrew,
      home-manager,
    }:
    let
      pkgs-neovim = import nixpkgs-neovim { system = "aarch64-darwin"; };
      configuration =
        { pkgs, config, ... }:
        {

          nixpkgs.config.allowUnfree = true;

          # List packages installed in system profile. To search by name, run:
          # $ nix-env -qaP | grep wget
          environment.systemPackages = [
            pkgs-neovim.neovim
            pkgs.act
            pkgs.amass
            pkgs.apkeep
            pkgs.apktool
            pkgs.asdf-vm
            pkgs.atlas
            pkgs.awscli2
            (pkgs.azure-cli.withExtensions [
              pkgs.azure-cli-extensions.aks-preview
              pkgs.azure-cli-extensions.quota
            ])
            pkgs.azure-storage-azcopy
            pkgs.bat
            pkgs.bun
            pkgs.cloc
            pkgs.cmake
            pkgs.dotnet-runtime_10
            pkgs.esbuild
            pkgs.exiftool
            pkgs.fd
            pkgs.ffmpeg
            pkgs.flyctl
            pkgs.fontconfig
            pkgs.fzf
            pkgs.gh
            pkgs.gh-stack
            pkgs.gitleaks
            pkgs.go
            pkgs.google-cloud-sdk
            pkgs.grpc
            pkgs.grpcui
            pkgs.grpcurl
            pkgs.home-manager
            pkgs.iruby
            pkgs.jadx
            pkgs.jdk17
            pkgs.jq
            pkgs.jupyter
            pkgs.jwt-cli
            pkgs.k9s
            pkgs.krew
            pkgs.kubebuilder
            pkgs.kubectl
            pkgs.kubelogin
            pkgs.kubernetes-helm
            pkgs.lazydocker
            pkgs.lazygit
            pkgs.lua
            pkgs.mdbook
            pkgs.minio-client
            pkgs.mkalias
            pkgs.mongosh
            pkgs.mypy
            pkgs.nerd-fonts.jetbrains-mono
            pkgs.ngrok
            pkgs.nixfmt
            pkgs.nmap
            pkgs.nodejs_22
            pkgs.openssl
            pkgs.opentofu
            pkgs.overmind
            pkgs.pandoc
            pkgs.pgcli
            pkgs.pnpm
            pkgs.poetry
            pkgs.pre-commit
            pkgs.prettier
            pkgs.redis
            pkgs.ripgrep
            pkgs.rubocop
            pkgs.rustfmt
            pkgs.rustup
            pkgs.silicon
            pkgs.sqlc
            pkgs.starship
            pkgs.stylua
            pkgs.supabase-cli
            pkgs.taplo
            pkgs.tcptraceroute
            pkgs.tectonic
            pkgs.terraform
            pkgs.terragrunt
            pkgs.tflint
            pkgs.tldr
            pkgs.tmux
            pkgs.tmuxinator
            pkgs.tree
            pkgs-neovim.tree-sitter # 0.25.x for nvim-treesitter's legacy master branch
            pkgs.tshark
            pkgs.typescript
            pkgs.uv
            pkgs.websocat
            pkgs.wget
            pkgs.yarn
            pkgs.yq-go
            pkgs.zoxide
          ];

          environment.etc."codex/config.toml".source = ../codex/config.toml;

          # Azure Storage Explorer's sign-in needs .NET and only reads this file.
          environment.etc."dotnet/install_location_arm64".text = ''
            ${pkgs.dotnet-runtime_10}/share/dotnet
          '';

          homebrew = {
            enable = true;
            brews = [
              "langchain-ai/tap/langsmith-cli"
              "libpq" # includes psql
              "libyaml"
              "poppler"
              "twilio/brew/twilio"
            ];
            casks = [
              "android-studio"
              "aside"
              "balenaetcher"
              "chatgpt"
              "claude"
              "claude-code"
              "cloudflare-warp"
              "discord"
              "docker-desktop"
              "ghostty"
              "google-chrome"
              "hammerspoon"
              "kimi"
              "linear"
              "lm-studio"
              "logi-options+"
              "microsoft-azure-storage-explorer"
              "minecraft"
              "mitmproxy"
              "notion"
              "postman"
              "raspberry-pi-imager"
              "rectangle"
              "setapp"
              "slack"
              "slack-cli"
              "spotify"
              "utm"
              "zen"
              "zoom"
            ];
            onActivation.cleanup = "zap";
            onActivation.autoUpdate = true;
            onActivation.upgrade = true;
          };

          fonts.packages = [
            pkgs.nerd-fonts.jetbrains-mono
          ];

          # Necessary for using flakes on this system.
          nix.settings.experimental-features = "nix-command flakes";

          # Enable alternative shell support in nix-darwin.
          # programs.fish.enable = true;

          system.activationScripts.extraActivation.text = ''
            softwareupdate --install-rosetta --agree-to-license
          '';

          system.defaults = {
            dock.persistent-apps = [
              "/Applications/Safari.app"
              "/System/Applications/Mail.app"
              "/System/Applications/Calendar.app"
              "/System/Applications/System Settings.app"
              "/Applications/Ghostty.app"
            ];
            dock.wvous-bl-corner = 1;
            dock.wvous-br-corner = 1;
            dock.autohide = true;
            dock.mineffect = "scale";
            finder.AppleShowAllExtensions = true;
            # minimum, decrease in UI
            NSGlobalDomain.InitialKeyRepeat = 15;
            NSGlobalDomain.KeyRepeat = 2;
            ".GlobalPreferences"."com.apple.mouse.scaling" = -1.0;

            # NOTE: configuration causes error
            # universalaccess.reduceMotion = true;

            # manual wallpaper setup
            # manual creation of Desktops with Keyboard Shortcuts:
            #   Keyboard > Keyboard Shortcuts > Mission Control > Mission Control
            #   Desktop & Dock -> Mission Control -> Automatically rearrange spaced based on most recent activity (disable)
            # Screenshot.app -> Options -> Save To -> Clipboard
          };

          # Set Git commit hash for darwin-version.
          system.configurationRevision = self.rev or self.dirtyRev or null;

          # Used for backwards compatibility, please read the changelog before changing.
          # $ darwin-rebuild changelog
          system.stateVersion = 5;

          system.primaryUser = "kmontocam";

          # The platform the configuration will be used on.
          nixpkgs.hostPlatform = "aarch64-darwin";

          users.users.kmontocam.home = "/Users/kmontocam";
        };
    in
    {
      # Build darwin flake using:
      # $ darwin-rebuild build --flake .#simple
      darwinConfigurations."kmontocam" = nix-darwin.lib.darwinSystem {
        modules = [
          configuration
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.kmontocam = import ./home.nix;
          }
          nix-homebrew.darwinModules.nix-homebrew
          {
            nix-homebrew = {
              enable = true;
              enableRosetta = true;
              user = "kmontocam";
              # nix-homebrew gets its default version label from its own lock file.
              package = nix-homebrew.inputs.brew-src // rec {
                version = "7.0.16";
                name = "brew-${version}";
              };
            };
          }
        ];
      };
    };
}
