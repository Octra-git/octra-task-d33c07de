{
  description = "Octra project: d33c07de-f1e5-4959-94b6-44f9dab0c817 - Напиши hello world на python";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          python3
          python3Packages.pip
          black
          ruff
        ];
        shellHook = ''
          echo "Octra development environment ready"
        '';
      };
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        name = "octra-project-d33c07de-f1e5-4959-94b6-44f9dab0c817";
        src = ./.;
        nativeBuildInputs = with pkgs; [
          python3
          python3Packages.pip
        ];
        installPhase = ''
          mkdir -p "$out"
          cp -r . "$out/"
        '';
      };
    };
}
