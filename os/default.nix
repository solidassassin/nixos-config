{ inputs, pkgs, ... }:

{
  imports = [
    inputs.umbriel.nixosModules.default

    ./environment.nix
    ./hardware.nix
    ./programs.nix
    ./security.nix
    ./services.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  time.timeZone = "Europe/Vilnius";

  users.users.agent = {
    isNormalUser = true;
    description = "Agent";
    extraGroups = [
      "wheel"
      "dialout"
    ];
    shell = pkgs.fish;
  };

  # This option defines the first version of NixOS you have installed on this
  # particular machine. Do NOT change it, see `man configuration.nix`.
  system.stateVersion = "25.05";
}
