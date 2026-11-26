{
  services.wayle = {
    enable = true;

    autoInstallDependencies = true;

    settings = {
      bar = {
        layout = [
          {
            moitor = "eDP-1";
            show = true;
            center = [
              "clock"
              "weather"
            ];
            left = [ "dashboard" ];
            right = [ "volume" ];
          }
        ];
      };
      modules = {
        clock = {
          format = "%H:%M:%S";
          dropdown-show-seconds = false;
        };
        weather = {
          location = "St.Petersburg";
          units = "imperial";
        };
      };
      osd = {
        monitor = "eDP-1";
      };
    };
  };
}
