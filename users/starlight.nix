{ inputs, ... }:
let
  dockerfiles = "${inputs.repo-root}/dockerfiles";
in
{
  imports = [
    "${inputs.repo-root}/users/ubuntu-server.nix"
    "${inputs.repo-root}/modules/codex.nix"
  ];

  home.file = {
    "docker/caddy/docker-compose.yml".source = "${dockerfiles}/caddy.yml";
    "docker/caddy/Caddyfile".source = "${dockerfiles}/Caddyfile";
    "docker/caddy/sites/.keep".text = "";
    "docker/adguard-home/docker-compose.yml".source = "${dockerfiles}/adguard-home.yml";
  };
}
