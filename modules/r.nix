{ config, lib, pkgs, ... }:
{
  options.languages.r = {
    enable = lib.mkEnableOption "R environment";
    extraPackages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [ ];
      description = "R packages to include with the interpreter.";
    };
  };

  config = lib.mkIf config.languages.r.enable {
    home.packages = [ (pkgs.rWrapper.override { packages = config.languages.r.extraPackages; }) ];
  };
}
