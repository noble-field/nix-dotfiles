{ inputs, pkgs, ... }:
{
  imports = [
    "${inputs.repo-root}/users/ubuntu-server.nix"
  ];

  home.packages = [ pkgs.caddy ];

  languages.python.extraPackages = ps: with ps; [
    jupyterlab
    ipykernel
    streamlit
    pandas
    pyarrow
    scipy
    seaborn
    plotly
    jupytext
    nbconvert
    pyyaml
    papermill
  ];
}
