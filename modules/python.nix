{ pkgs, lib, config, ... }:
let
  cfg = config.languages.python;
in {
  options.languages = {
    python.enable = lib.mkEnableOption "python environment and LSP";
    python.package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.python314;
      description = "Python interpreter, for example pkgs.python312 or pkgs.python314. The flake lock pins its exact patch version.";
    };
    python.extraPackages = lib.mkOption {
      type = lib.types.functionTo (lib.types.listOf lib.types.package);
      default = _: [ ];
      description = "Additional dependencies from the selected interpreter's package set.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ (cfg.package.withPackages (ps:
      (with ps; [
        numpy
        requests
        matplotlib
      ]) ++ cfg.extraPackages ps)) ];

    programs.neovim.extraPackages = with pkgs; [
      pyright
    ];

    programs.neovim.initLua = lib.mkAfter ''
      vim.lsp.config.pyright = {
        cmd = { 'pyright-langserver', '--stdio' },
        filetypes = { 'python' },
        settings = {
          python = {
            analysis = {
              typeCheckingMode = "basic",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "workspace",
            }
          }
        }
      }
      vim.lsp.enable('pyright')
    '';
  };
}
