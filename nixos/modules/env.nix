# { pkgs, ... }:
{
  environment.variables = {
    NH_FLAKE = "/home/hxteher/my_dots";
    NH_OS_FLAKE = "/home/hxteher/my_dots";
    NIXOS_OZONE_WL = "1";
    # QT_QPA_PLATFORMTHEME = "generic";
    MOZ_ENABLE_WAYLAND = "1";
    # WINELOADER = "${pkgs.wineWow64Packages.stagingFull}/bin/wine}";

    # LD_LIBRARY_PATH = "/run/current-system/sw/lib";
    # GDK_BACKEND = "wayland,x11";
    # ELECTRON_OZONE_PLATFORM = "auto";
    # SDL_VIDEODRIVER = "wayland,x11";
    # RUSTUP_HOME = "$HOME/.rustup"
    # CARGO_HOME = "$HOME/.cargo"
  };
}
