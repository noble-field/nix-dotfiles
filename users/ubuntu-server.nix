{ inputs, ... }:
{
  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";

  home.stateVersion = "26.05";

  imports = [
    "${inputs.repo-root}/modules/common.nix"
    "${inputs.repo-root}/modules/languages.nix"
    "${inputs.repo-root}/modules/codex.nix"
  ];

  languages = {
    cpp = {
      enable = true;
    };
    python = {
      enable = true;
    };
  };

  programs.home-manager.enable = true;
}
