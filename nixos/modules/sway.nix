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
    brightnessctl
    pavucontrol
    networkmanagerapplet
    swaybg
    nautilus
    libnotify
  ];

  services.gnome.gnome-keyring.enable = true;
  services.power-profiles-daemon.enable = true;

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };


  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  xdg.mime.defaultApplications = {
    "inode/directory" = "org.gnome.Nautilus.desktop";
  };

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd sway";
      user = "greeter";
    };
  };
}
