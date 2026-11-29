{ pkgs, ... }:

{
  services.udev.packages = [
    pkgs.libmtp
    (pkgs.writeTextFile {
      name = "jdslabs-dfu-udev-rules";
      destination = "/etc/udev/rules.d/50-jdslabs-dfu.rules";
      text = ''
        SUBSYSTEM=="usb", ATTR{idVendor}=="152a", ATTR{idProduct}=="88fa", TAG+="uaccess"
        SUBSYSTEM=="usb", ATTR{idVendor}=="152a", ATTR{idProduct}=="88fc", TAG+="uaccess"
      '';
    })
  ];

  services = {
    gnome.gnome-keyring.enable = true;
    gvfs.enable = true;
    tumbler.enable = true;
    udisks2.enable = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "agent" ];

    settings = {
      session.default = "Umbriel";
      user.default = "agent";
      cursor.size = 24;
      appearance.hide_logo = true;

      keyboard = {
        layout = "us,lt";
        options = "grp:alt_shift_toggle";
      };

      output = {
        name = "DP-2";
        width = 3440;
        height = 1440;
        scale = 1.0;
      };
    };

    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
  };

  services.hardware.openrgb = {
    enable = true;
    motherboard = "amd";
  };
}
