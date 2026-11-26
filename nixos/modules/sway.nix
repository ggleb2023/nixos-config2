{ config, inputs, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    mako
    waybar
    wofi
    alacritty
    swaylock
    swayidle
    wl-clipboard
    grim
    slurp
  ];

  services.gnome.gnome-keyring.enable = true;

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd sway";
      user = "greeter";
    };
  };
}
