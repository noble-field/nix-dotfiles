{ config, lib, pkgs, ... }:
let
  cfg = config.languages.java;
in
{
  options.languages.java = {
    enable = lib.mkEnableOption "Java development environment";
    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.jdk_headless;
      description = "JDK to install and use as Maven's default.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [
      cfg.package
      (pkgs.maven.override { jdk_headless = cfg.package; })
    ];
  };
}
