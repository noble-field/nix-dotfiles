{ config, lib, pkgs, inputs, ... }:

{
  home.sessionVariables.SUDO_EDITOR = "${config.programs.neovim.finalPackage}/bin/nvim";

  # A new zsh can inherit Home Manager's session-loaded flag from an older shell.
  programs.zsh.envExtra = ''
    export SUDO_EDITOR=${lib.escapeShellArg config.home.sessionVariables.SUDO_EDITOR}
  '';

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      vim-airline
      vim-airline-themes
      fzf-vim
      nvim-web-devicons
      {
        plugin = nvim-tree-lua;
        type = "lua";
        config = builtins.readFile "${inputs.repo-root}/configs/nvim/nvim-tree.lua";
      }
      nvim-lspconfig
      nvim-cmp
      cmp-nvim-lsp
      luasnip
    ];

    extraPackages = with pkgs; [
      nil
    ];

    initLua = builtins.readFile "${inputs.repo-root}/configs/nvim/init.lua";
  };

}
