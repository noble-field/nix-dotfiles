{ config, inputs, pkgs, ... }:
{
  imports = [
    "${inputs.repo-root}/users/ubuntu-server.nix"
    "${inputs.repo-root}/modules/codex.nix"
    "${inputs.repo-root}/modules/experiment-tools.nix"
  ];

  home.sessionPath = [ "${config.home.profileDirectory}/bin" ];

  languages = {
    java = {
      enable = true;
      package = pkgs.jdk21_headless;
    };
    r = {
      enable = true;
      extraPackages = [ pkgs.rPackages.randomForest ];
    };
    python = {
      package = pkgs.python314;
      extraPackages = ps: with ps; [
        psutil
        pyyaml
        scikit-learn
      ];
    };
  };
}
