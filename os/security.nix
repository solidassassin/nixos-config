{ ... }:

{
  security.rtkit.enable = true;

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id == "org.freedesktop.systemd1.manage-units" && subject.user == "agent") {
          var unit = action.lookup("unit");
          if (unit == "wg-quick-home.service" || unit == "wg-quick-airvpn-eu.service") {
              return polkit.Result.YES;
          }
      }
    });
  '';

  networking = {
    hostName = "grease-machine";
    wireless.iwd.enable = true;
  };

  networking.wg-quick.interfaces = {
    home.configFile = "/etc/wireguard/home.conf";
    airvpn-eu = {
      configFile = "/etc/wireguard/airvpn-eu.conf";
      autostart = false;
    };
  };
}
