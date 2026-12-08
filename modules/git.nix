{ config, lib, pkgs, inputs, ... }:

{
  programs.git = {
    enable = true;
    settings = lib.mkMerge [
      {
        user = {
          name = "Shun Kida";
          email = "creative.spider.2013@gmail.com";
        };
        init.defaultBranch = "main";
        core.editor = "nvim";
      }
      (lib.mkIf config.programs.delta.enable {
        core.pager = lib.getExe config.programs.delta.package;
        diff.colorMoved = "default";
        merge.conflictStyle = "diff3";
      })
    ];
  };

  programs.delta = lib.mkIf config.programs.delta.enable {
    enableGitIntegration = true;
    options.navigate = true;
  };

  programs.neovim.plugins = with pkgs.vimPlugins; [
    {
      plugin = gitsigns-nvim;
      type = "lua";
      config = builtins.readFile "${inputs.repo-root}/configs/nvim/gitsigns-nvim.lua";
    }
  ];

  programs.lazygit = {
    enable = true;
  };
}
