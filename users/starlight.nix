{ inputs, ... }:
{
  imports = [
    "${inputs.repo-root}/users/ubuntu-server.nix"
    "${inputs.repo-root}/modules/codex.nix"
  ];
  
  home.file = {
    "docker/adguard-home/docker-compose.yml".source =
      "${inputs.repo-root}/dockerfiles/adguard-home.yml";
  };
}
