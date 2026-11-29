{ pkgs, ... }:

{
  programs = {
    umbriel.enable = true;
    fish.enable = true;
    nix-ld.enable = true;
    gamemode.enable = true;
  };

  programs.thunar = {
    enable = true;
    plugins = with pkgs; [
      thunar-archive-plugin
      thunar-volman
    ];
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };

  programs.firefox = {
    enable = true;
    preferences = {
      "dom.webserial.enabled" = true;
      "media.hardware-video-decoding.force-enabled" = true;
      "dom.webgpu.enabled" = true;
      "gfx.webgpu.ignore-blocklist" = true;
      "widget.use-mutter-clipboard" = true;
    };
  };
}
