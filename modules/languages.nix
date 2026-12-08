{ inputs, ... }:
{
  imports = [
    "${inputs.repo-root}/modules/cpp.nix"
    "${inputs.repo-root}/modules/python.nix"
    "${inputs.repo-root}/modules/java.nix"
    "${inputs.repo-root}/modules/r.nix"
  ];
}
