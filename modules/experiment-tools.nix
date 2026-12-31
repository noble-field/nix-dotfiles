{ pkgs, ... }:
let
  shmTimeoutSeconds = 60;
  experimentFabric = pkgs.libfabric.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      # AMSH_POLL_UNTIL reuses the 2 s minimum connect timeout for queue
      # stalls. Extend only this wait, leaving connection setup unchanged.
      substituteInPlace prov/psm3/psm3/ptl_am/am_reqrep_shmem.c \
        --replace-fail 'psm3_cycles_left(block_start, PSMI_MIN_EP_CONNECT_TIMEOUT)' \
                       'psm3_cycles_left(block_start, ${toString shmTimeoutSeconds} * NSEC_PER_SEC)'
    '';

    postInstall = (old.postInstall or "") + ''
      # Let the experiment runner identify the timeout of the loaded library.
      mkdir -p "$out/share/libfabric"
      echo ${toString shmTimeoutSeconds} > "$out/share/libfabric/psm3-shm-timeout-sec"
    '';
  });
  experimentMPI = pkgs.openmpi.override { libfabric = experimentFabric; };
in
{
  home.packages = with pkgs; [
    numactl experimentMPI experimentMPI.dev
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
