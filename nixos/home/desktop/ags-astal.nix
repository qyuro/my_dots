{ inputs, pkgs, ... }:
{
  programs.ags = {
    enable = true;

    configDir = null;

    extraPackages = with inputs.astal.packages.${pkgs.system}; [
      io
      astal4
      battery
      network
      bluetooth
      wireplumber
      tray
      notifd
      hyprland
    ];
  };
}
