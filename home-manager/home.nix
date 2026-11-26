# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  # You can import other home-manager modules here
  imports = [
    inputs.nix-doom-emacs-unstraightened.homeModule
    #../nixos/modules/niri.nix
    # If you want to use home-manager modules from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModule

    # You can also split up your configuration and import pieces of it here:
    # ./nvim.nix
  ];

  #nixpkgs = {
  ## You can add overlays here
  #overlays = [
  ## If you want to use overlays exported from other flakes:
  ## neovim-nightly-overlay.overlays.default
  #
  ## Or define it inline, for example:
  ## (final: prev: {
  ##   hi = final.hello.overrideAttrs (oldAttrs: {
  ##     patches = [ ./change-hello-to-hi.patch ];
  ##   });
  ## })
  #];
  ## Configure your nixpkgs instance
  #config = {
  ## Disable if you don't want unfree packages
  #allowUnfree = true;
  ## Workaround for https://github.com/nix-community/home-manager/issues/2942
  #allowUnfreePredicate = _: true;
  #};
  #};

  home = {
    username = "gleb";
    homeDirectory = "/home/gleb";
  };

  # Add stuff for your user as you see fit:
  # programs.neovim.enable = true;
  home.packages = [
    (pkgs.writeShellScriptBin "nv" ''
      exec nix run ~/flakes/nixos-config2 "$@"
    '')
  ];

  home.file.".icons/default".source = "${pkgs.vanilla-dmz}/share/icons/Vanilla-DMZ";

  # GTK theming settings
  gtk = {
    enable = true;
    #Icon Theme
    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
      # package = pkgs.kdePackages.breeze-icons;
      # name = "Breeze-Dark";
    };
  };
  home.file.".local/share/nix-doom/config-local.el".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config2/doom.d/config-local.el";

  programs = {

    codex = {
      enable = true;
    };
    
    doom-emacs = {
      enable = true;
      doomLocalDir = config.home.homeDirectory + "/.local/share/nix-doom";
      emacs = pkgs.emacs-pgtk;
    };

    fish = {
      enable = true;
      interactiveShellInit = ''
        set fish_greeting # Disable greeting
      '';
      shellInit = ''
        ${pkgs.direnv}/bin/direnv hook fish | source
      '';
      plugins = [
        # Manually packaging and enable a plugin
        {
          name = "z";
          src = pkgs.fetchFromGitHub {
            owner = "jethrokuan";
            repo = "z";
            rev = "e0e1b9dfdba362f8ab1ae8c1afc7ccf62b89f7eb";
            sha256 = "0dbnir6jbwjpjalz14snzd3cgdysgcs3raznsijd6savad3qhijc";
          };
        }
      ];
    };

    home-manager.enable = true;

    alacritty = {
      enable = true;
      theme = "xterm";
      settings = {
        window.opacity = 1.0;
        font.size = 16.0;
        window.decorations = "None";
        font = {
          normal = {
            family = "Iosevka Nerd Font Mono";
            style = "Regular";
          };
        };
      };
    };

    git = {
      enable = true;
      settings.user.name = "ggleb2023";
      settings.user.email = "151332451+ggleb2023@users.noreply.github.com";
      signing = {
        key = "~/.ssh/id_ed25519.pub";
        signByDefault = true;
      };
      settings = {
        gpg.format = "ssh";
        commit.gpgsign = true;
        tag.gpgsign = true;
        user.signingkey = "~/.ssh/id_ed25519.pub";
      };
    };

    ssh = {
      enable = true;
      extraConfig = ''
        IdentityFile ~/.ssh/id_ed25519
      '';
    };

    vim = {
      enable = true;
      plugins = with pkgs.vimPlugins; [ vim-airline ];
      settings = {
        ignorecase = true;
      };
      extraConfig = ''
              set mouse=a
        set shiftwidth=4 smarttab
      '';
    };
  };

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "26.05";
}
