{ osConfig, lib, pkgs, ... }:

{
  home.packages = [
    (lib.mkIf osConfig.machineSpecific.server
      (pkgs.llama-cpp.override { cudaSupport = true; }))
  ];
}
