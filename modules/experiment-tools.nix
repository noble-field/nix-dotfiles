{ pkgs, ... }:
{
  home.packages = with pkgs; [
    numactl openmpi openmpi.dev
    bison flex pkg-config
    elfutils pahole
    perf
    memcached redis
    (runCommand "ycsb-python2" { } ''
      mkdir -p "$out/bin"
      ln -s ${pypy27}/bin/pypy "$out/bin/python2"
    '')
  ];
}
