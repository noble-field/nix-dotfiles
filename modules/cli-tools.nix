{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    ripgrep
    fd
    bat
    dust
    duf
    unzip
    (writeShellApplication {
      name = "clip";
      runtimeInputs = [ coreutils ];
      text = builtins.readFile "${inputs.repo-root}/configs/commands/clip.sh";
    })
  ];

  programs.delta.enable = true;

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultOptions = [
      "--height 50%"
      "--layout=reverse"
      "--border"
      "--inline-info"
    ];
    fileWidget = {
      command = "rg --files --hidden --follow --glob '!.git/*'";
      options = [
        "--preview 'bat --color=always --style=header,grid --line-range :100 {}'"
      ];
    };
  };

  programs.eza = {
    enable = true;
    icons = "auto";
    git = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [
      "--cmd cd"
    ];
  };
}
