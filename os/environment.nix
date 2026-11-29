{ pkgs, ... }:

{
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    LIBVA_DRIVER_NAME = "nvidia";
    # TODO: Remove later
    MOZ_DISABLE_RDD_SANDBOX = "1";
    # TODO: Check if this is redundant
    NVD_BACKEND = "direct";
  };

  environment.systemPackages = with pkgs; [
    curl
    git
    bat
    libargon2
    openssl
    ghostty
    killall
    usbutils
    glib
    wl-clipboard
    unzip
    via
    playerctl
    jq
    netcat
    ripgrep
    gcc
    libva-utils
    mesa-demos
  ];
}
