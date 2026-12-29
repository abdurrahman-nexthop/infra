{ inputs, ... }:
{
  flake.modules.homeManager.dev =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      neovim = config.programs.nixvim.build.package;

      nvim = pkgs.writeShellScriptBin "nvim" ''
        if [ -n "''${REX_BLOCK-}" ] && [ -z "''${NVIM-}" ] && [ $# -le 1 ] \
          && [ "''${1#[-+]}" = "''${1-}" ] && [ -t 0 ] && [ -t 1 ]; then
          case "''${1-}" in
            /*) path=$1 ;;
            *) path=$PWD/''${1-} ;;
          esac
          rex do -b "$REX_BLOCK" open_project path="$path" >/dev/null && exit 0
        fi
        exec ${neovim}/bin/nvim "$@"
      '';
    in
    {
      home.packages = [ (lib.hiPrio nvim) ];

      xdg.configFile."rex/rex_nvim".source = inputs.rex-nvim;
      xdg.configFile."rex/init.lua".text = ''
        require("rex_nvim") { nvim = "${pkgs.neovim-unwrapped}/bin/nvim" }
      '';
    };
}
