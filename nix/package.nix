{ pkgs, ... }:
pkgs.writers.writeNuBin "nix-remote" {
  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (pkgs.lib.makeBinPath (
      with pkgs;
      [
        nix-eval-jobs
        nix-fast-build
      ]
    ))
  ];
} (pkgs.lib.readFile ../src/nix-remote.nu)
