{
  pkgs,
  ...
}:
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    extraConfig = ''
      hl.on("hyprland.start", function ()
        -- hl.exec_cmd("${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent")
      end)
      ${builtins.readFile ./hypr/hyprland.lua}
    '';
    xwayland.enable = true;
    package = null;
    portalPackage = null;
  };
}
