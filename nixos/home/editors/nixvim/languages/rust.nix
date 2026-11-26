{ pkgs, ... }:
{
  programs.nixvim = {
    plugins.lsp.servers.rust_analyzer = {
      enable = true;

      installCargo = false;
      installRustc = false;

      settings = {
        check.command = "clippy";

        cargo = {
          allFeatues = true;
          buildScripts.enable = true;
        };

        proMacro.enable = true;

        diagnostics = {
          enable = true;
          experimental.enable = true;
        };

        inlayHints = {
          enable = true;
          chainingHints.enable = true;
          parameterHints.enable = true;
          typeHints.enable = true;
        };
      };
    };

    plugins.crates.enable = true;

    plugins.conform-nvim.settings = {
      formatters_by_ft = {
        rust = [ "rustfmt" ];
      };
      formatters = {
        rustfmt = {
          command = "${pkgs.rustfmt}/bin/rustfmt";
          stdin = true;
        };
      };
    };
  };
  home.packages = with pkgs; [
    rustup
  ];
}
