{ inputs, pkgs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
    inputs.umbriel.homeModules.default
    inputs.luciole.homeModules.default
    inputs.mynvim.homeModules.default

    ./services.nix
    ./programs.nix
  ];

  home.stateVersion = "25.05";

  home.packages = with pkgs; [
    tree
    go
    zig
    sshpass
    nerd-fonts.jetbrains-mono
    siril
    shotwell
    element-desktop
    stellarium
    ddcutil
    imapsync
    flare-signal
    restic
    qbittorrent
    mailsy
    libnotify
    julia-bin
    btop
    ouch-rar
    boilr
    rapidraw
    kicad
    android-tools
    sone
    imagemagick
    exiftool
    photocraft
    dig
  ];

  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;

    gtk.enable = true;
    x11.enable = true;
  };

  fonts.fontconfig.enable = true;

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3";
      package = pkgs.adw-gtk3;
    };

    gtk4.theme = null;
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
  };
}
