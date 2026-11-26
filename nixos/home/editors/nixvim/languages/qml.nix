{ pkgs, ... }:
{
  programs.nixvim = {
    plugins.lsp.servers.qmlls = {
      enable = true;
      package = pkgs.kdePackages.qtdeclarative;
    };
    plugins.conform-nvim.settings = {
      formatters_by_ft = {
        qml = [ "qmlformat" ];
      };
      formatters = {
        qmlformat = {
          command = "${pkgs.kdePackages.qtdeclarative}/bin/qmlformat";
          stdin = false;
          args = [
            "-i"
            "$FILENAME"
          ];
        };
      };
    };
  };
  home.packages = with pkgs; [
    kdePackages.qtdeclarative
  ];
}
