{
  description = "Garnix CI probe";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      checks.${system}.probe = pkgs.runCommand "kvk-garnix-probe" {} ''
        echo "GARNIX_PROBE_START"
        uname -a
        nproc
        cat /proc/meminfo | head -n 3
        df -h /
        echo "GARNIX_PROBE_OK" > $out
      '';
    };
}
